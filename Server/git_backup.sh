#!/bin/bash
set -e

cd "$(dirname "$0")"

# 変更がなければ何もしない
if [ -z "$(git status --porcelain)" ]; then
  echo "No changes. Skip."
  exit 0
fi

git add .
git commit -m "backup $(date '+%Y%m%d_%H%M%S')"
git push

echo "Backup done."
