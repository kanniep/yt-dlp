#!/usr/bin/env bash
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
  DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
  SOURCE="$(readlink "$SOURCE")"
  [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
SCRIPT_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
exec "$SCRIPT_DIR/yt-dlp.sh" --cookies-from-browser firefox -N 16 --write-subs --sub-langs "th.*" --embed-subs -o "%(series)s - S%(season_number)02dE%(episode_number)02d - %(title)s.%(ext)s" "$@"
