#!/usr/bin/env bash
# UVE template installer for Linux, macOS and Git Bash.
# Windows CMD / PowerShell / double-click: use install.cmd instead.
set -euo pipefail

REPO="https://github.com/worriee/uveworkflow.git"
TMP=""
MERGE_TMP=""

say() { printf '%s\n' "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

command -v git >/dev/null 2>&1 || die "git not found. Install it from https://git-scm.com/downloads"

cleanup() {
  if [ -n "$TMP" ]; then rm -rf "$TMP"; fi
  if [ -n "$MERGE_TMP" ]; then rm -f "$MERGE_TMP"; fi
}
trap cleanup EXIT

# UVE_SRC=/path/to/clone skips the clone. Useful for testing a local checkout.
if [ -n "${UVE_SRC:-}" ]; then
  SRC="$UVE_SRC"
  [ -d "$SRC" ] || die "UVE_SRC is not a directory: $SRC"
else
  TMP="$(mktemp -d)"
  SRC="$TMP/uveworkflow"
  say "Cloning uveworkflow..."
  git clone --depth 1 "$REPO" "$SRC" >/dev/null || die "git clone failed. Check your network."
fi

templates=(.opencode .kilo .pi .claude .roo .clinerules .agents)
labels=(OpenCode Kilo Pi "Claude Code" Roo Cline Antigravity)

# Files that must sit in the project root instead of inside the template folder.
root_files() {
  case "$1" in
    .opencode) printf '%s\n' AGENTS.md opencode.json ;;
    .kilo)     printf '%s\n' AGENTS.md kilo.json ;;
    .pi)       printf '%s\n' AGENTS.md ;;
    .claude)   printf '%s\n' CLAUDE.md ;;
  esac
}

say ""
say "Pick a template:"
for idx in "${!templates[@]}"; do
  printf '  %d) %-12s %s\n' "$((idx + 1))" "${labels[$idx]}" "${templates[$idx]}"
done
count="${#templates[@]}"
printf 'Choice [1-%d]: ' "$count"
read -r choice || die "no input"
case "$choice" in ''|*[!0-9]*) die "enter a number from 1 to $count" ;; esac
[ "$choice" -ge 1 ] && [ "$choice" -le "$count" ] || die "enter a number from 1 to $count"
TPL="${templates[$((choice - 1))]}"
LABEL="${labels[$((choice - 1))]}"

say ""
printf 'Project path (paste, then Enter): '
read -r dest || die "no input"
dest="$(printf '%s' "$dest" | tr -d '\r')"
dest="${dest%\"}"; dest="${dest#\"}"
dest="${dest%\'}"; dest="${dest#\'}"
dest="${dest//\\//}"
dest="${dest/#\~/$HOME}"
while [ "${#dest}" -gt 1 ] && [ "${dest%/}" != "$dest" ]; do dest="${dest%/}"; done
[ -n "$dest" ] || die "no path given"
[ -d "$dest" ] || die "not a directory: $dest"
dest="$(cd "$dest" && pwd)" || die "cannot open: $dest"

[ -d "$SRC/$TPL" ] || die "template missing from source: $TPL"
[ ! -e "$dest/$TPL" ] || die "$dest/$TPL already exists. Use -update inside the agent to upgrade it."

roots="$(root_files "$TPL")"
conflicts=""
for f in $roots; do
  if [ -e "$dest/$f" ] || [ -L "$dest/$f" ]; then
    case "$f" in
      AGENTS.md|CLAUDE.md)
        if [ ! -f "$dest/$f" ]; then conflicts="$conflicts $f"; fi
        ;;
      *)
        conflicts="$conflicts $f"
        ;;
    esac
  fi
done
[ -z "$conflicts" ] || die "already present at project root:$conflicts. Move or remove them first."

say ""
say "Installing $LABEL into $dest ..."
mkdir -p "$dest/$TPL"
cp -R "$SRC/$TPL/." "$dest/$TPL/"

if [ -n "$roots" ]; then
  for f in $roots; do
    tpl_file="$dest/$TPL/$f"
    [ -f "$tpl_file" ] || continue
    target="$dest/$f"
    if [ ! -e "$target" ] && [ ! -L "$target" ]; then
      mv "$tpl_file" "$target"
      say "  moved $TPL/$f -> $f"
    elif ! LC_ALL=C grep -q '[^[:space:]]' "$target"; then
      mv -f "$tpl_file" "$target"
      say "  replaced empty $f with $TPL/$f"
    elif cmp -s "$target" "$tpl_file"; then
      rm -f "$tpl_file"
      say "  kept $f (identical to $TPL/$f)"
    else
      MERGE_TMP="$(mktemp "$dest/.uve-merge.XXXXXX")"
      cp -p "$target" "$MERGE_TMP"
      if [ "$(tail -c 1 "$target" | wc -l)" -eq 0 ]; then
        printf '\n' >> "$MERGE_TMP"
      fi
      printf '\n---\n\n' >> "$MERGE_TMP"
      cat "$tpl_file" >> "$MERGE_TMP"
      mv "$MERGE_TMP" "$target"
      MERGE_TMP=""
      rm -f "$tpl_file"
      say "  merged $f (existing content kept above ---; $TPL/$f appended below)"
    fi
  done
fi

ignore_list="$TPL/"
if [ -n "$roots" ]; then ignore_list="$ignore_list $roots"; fi
if [ -s "$dest/.gitignore" ]; then
  header=0
else
  printf '# UVE workflow\n' > "$dest/.gitignore"
  header=1
fi
for f in $ignore_list; do
  if ! grep -qxF "$f" "$dest/.gitignore"; then
    if [ "$header" -eq 0 ]; then
      printf '\n# UVE workflow\n' >> "$dest/.gitignore"
      header=1
    fi
    printf '%s\n' "$f" >> "$dest/.gitignore"
    say "  .gitignore += $f"
  fi
done

say ""
say "Done. $LABEL installed."
say "Next: open $dest in your agent and run -setup"
say ""
say "Thanks for using uveworkflow template! :> -julry"
