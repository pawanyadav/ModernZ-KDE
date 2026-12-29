#!/usr/bin/env bash
set -euo pipefail
umask 077
here=$(cd -- "$(dirname -- "$0")" && pwd)
dest=${MPV_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}/mpv}
state=${XDG_STATE_HOME:-$HOME/.local/state}/modernz-kde
files=(fonts/modernz-icons.ttf mpv.conf scripts/modernz.lua scripts/kdeplayer.lua script-opts/modernz.conf script-opts/kdeplayer.conf)
die() { printf '%s\n' "$*" >&2; exit 1; }
mode=${1:-install}
case "$mode" in
  install)
    # Stage the flat GitHub checkout in the directory layout mpv reads.
    source_dir=$(mktemp -d)
    trap 'rm -rf -- "$source_dir"' EXIT
    mkdir -p "$source_dir"/{scripts,script-opts,fonts}
    for f in "${files[@]}"; do
      cp -- "$here/${f##*/}" "$source_dir/$f"
    done
    ;;
  restore)
    [[ -f "$state/latest" ]] || die "No backup recorded."
    IFS= read -r source_dir < "$state/latest"
    [[ "$source_dir" == "$state"/backup.* && -f "$source_dir/complete" ]] || die "Backup unavailable."
    [[ "$(cat "$source_dir/location")" == "$dest" ]] || die "Use the same mpv config directory as during installation."
    ;;
  *) die "Usage: bash setup.sh [install|restore]" ;;
esac
mkdir -p "$dest/fonts" "$state" "$dest/scripts" "$dest/script-opts"
for f in "${files[@]}"; do
  [[ ! -L "$dest/$f" && ( ! -e "$dest/$f" || -f "$dest/$f" ) ]] || die "Please manage this symlink or special file manually: $dest/$f"
  [[ -s "$source_dir/$f" || ( "$mode" == restore && -e "$source_dir/$f.absent" ) || ( "$mode" == restore && -f "$source_dir/$f" ) ]] || die "Missing $f"
done
bak=$(mktemp -d "$state/backup.XXXXXXXX")
mkdir -p "$bak/fonts" "$bak/scripts" "$bak/script-opts"
printf '%s\n' "$dest" > "$bak/location"
for f in "${files[@]}"; do
  if [[ -f "$dest/$f" ]]; then cp -p -- "$dest/$f" "$bak/$f"; else touch "$bak/$f.absent"; fi
done
touch "$bak/complete"
printf '%s\n' "$bak" > "$state/latest"
printf 'Backup saved in %s\n' "$bak"
apply_files() {
  local base=$1 f temp
  for f in "${files[@]}"; do
    if [[ -f "$base/$f.absent" ]]; then
      rm -f -- "$dest/$f"
    else
      temp=$(mktemp "$dest/$f.XXXXXXXX")
      cp -p -- "$base/$f" "$temp"
      mv -f -- "$temp" "$dest/$f"
    fi
  done
}
trap 'trap - ERR; echo "Rolling back failed installation" >&2; apply_files "$bak"; exit 1' ERR
apply_files "$source_dir"
trap - ERR
printf '%s complete in %s\n' "$mode" "$dest"
if [[ "$mode" == install ]]; then
  if ! command -v ffmpeg >/dev/null; then echo 'FFmpeg missing. Built-in preview requires ffmpeg.'; fi
  if ! command -v mpv >/dev/null; then echo 'mpv was not found in PATH.'; fi
  if [[ -e "$dest/scripts/autoload.lua" ]]; then echo 'Existing autoload.lua detected. Set folder_queue=no in script-opts/kdeplayer.conf to use it alone.'; fi
  echo 'Restart mpv. To undo the latest install, run bash setup.sh restore'
fi
