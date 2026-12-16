#!/bin/sh
# Cloudflare Workers 配信用の dist/ を作る。
#
# ここに書いたものだけが公開される。
# 新しい公開ファイルを足すときは、下の ITEMS に追記すること。
# img/ はフォルダごと公開されるので、元写真（未加工の原本など）を置かないこと。
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

ITEMS="index.html party pizza wedding-after-party css js img fonts favicon.ico robots.txt sitemap.xml 404.html _redirects"

# 先に全て存在するか確認する
for item in $ITEMS; do
  if [ ! -e "$item" ]; then
    echo "ERROR: $item が見つかりません（build-dist.sh の ITEMS を確認）" >&2
    exit 1
  fi
done

rm -rf dist
mkdir dist

for item in $ITEMS; do
  cp -R "$item" dist/
done

# .DS_Store などのドットファイルを除外
find dist -name '.*' ! -name . ! -name .. -exec rm -rf {} + 2>/dev/null || true

echo "dist/ の中身:"
find dist | sort
