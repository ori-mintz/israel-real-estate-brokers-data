#!/usr/bin/env bash
# Pull the published CSV extracts and commit them if anything changed.
# Runs on the server from cron; a no-op day makes no commit.
set -euo pipefail
cd "$(dirname "$0")"
for f in cities monthly exams; do
  curl -fsS --max-time 60 "https://realestateoffice.co.il/statistics/$f.csv" -o "data/$f.csv"
done
if [ -n "$(git status --porcelain data)" ]; then
  git add data
  git -c user.name="madrich-data-bot" -c user.email="ori@orimintzmedia.co.il" \
    commit -q -m "עדכון נתונים, $(date +%F)"
  git push -q origin HEAD
  echo "pushed $(date +%F)"
else
  echo "no change $(date +%F)"
fi
