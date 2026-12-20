#!/bin/sh
# Adds mp3 files to podcasts/, pushes them and prints their public addresses.
#   ./add.sh FILE.mp3 [FILE2.mp3 …]
set -e
cd "$(dirname "$0")"
[ $# -gt 0 ] || { echo "사용법: ./add.sh 파일.mp3 [파일2.mp3 …]"; exit 1; }
base="https://hanescargot.github.io/hanssi-audio/podcasts"
names=""
for f in "$@"; do
  [ -f "$f" ] || { echo "파일이 없어요: $f"; exit 1; }
  size=$(wc -c < "$f")
  [ "$size" -lt 100000000 ] || { echo "100MB가 넘어서 GitHub에 올릴 수 없어요: $f"; exit 1; }
  # Address-safe name: spaces → -, only letters, digits, . _ -
  name=$(basename "$f" | tr ' ' '-' | LC_ALL=C tr -cd 'A-Za-z0-9._-')
  case "$name" in *.mp3|*.m4a) ;; *) name="$name.mp3" ;; esac
  [ -n "${name%.*}" ] || name="episode-$(date +%Y%m%d-%H%M%S).mp3"
  cp "$f" "podcasts/$name"
  git add "podcasts/$name"
  names="$names $name"
done
git commit -q -m "Add$names"
git push -q
echo "올렸어요. 1분쯤 뒤부터 열려요:"
for n in $names; do echo "  $base/$n"; done
