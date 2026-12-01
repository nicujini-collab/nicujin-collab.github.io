#!/bin/sh
# Publish Mijin's Private Office to GitHub Pages.
# Usage: sh deploy.sh [repo-name]      (default: nicujini-collab.github.io)
set -e
OWNER=nicujini-collab
REPO=${1:-nicujini-collab.github.io}
cd "$(dirname "$0")"

echo "==> remote"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$OWNER/$REPO.git"

echo "==> push"
git push -u origin main

echo "==> pages"
gh api -X POST "repos/$OWNER/$REPO/pages" \
  -f build_type=legacy -f 'source[branch]=main' -f 'source[path]=/' 2>&1 \
  || gh api -X PUT "repos/$OWNER/$REPO/pages" \
       -f build_type=legacy -f 'source[branch]=main' -f 'source[path]=/' 2>&1 || true

if [ "$REPO" = "$OWNER.github.io" ]; then
  URL="https://$OWNER.github.io/"
else
  URL="https://$OWNER.github.io/$REPO/"
fi
echo "==> waiting for $URL"
i=0
while [ $i -lt 40 ]; do
  code=$(curl -s -o /dev/null -w '%{http_code}' "$URL")
  echo "  $(date +%H:%M:%S) HTTP $code"
  [ "$code" = "200" ] && { echo "OK $URL"; exit 0; }
  i=$((i+1)); sleep 15
done
echo "not live yet: $URL"
exit 1
