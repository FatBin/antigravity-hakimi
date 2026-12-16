#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/usr/bin:/bin:/usr/sbin:/sbin:/usr/local/bin:$PATH"
src=/Applications/Antigravity.app
dest="$HOME/Applications/哈基米.app"
[[ "$(uname -m)" == x86_64 ]] || exit 1
echo '正在核验 Google 原版签名。校验失败时将停止安装。'
codesign --verify --strict --deep --verbose=1 -R '=anchor apple generic and identifier "com.google.antigravity" and certificate leaf[subject.OU] = "EQHXZ8M8AV"' "$src"
node -e 'const [major,minor]=process.versions.node.split(".").map(Number); if (major<22 || (major===22 && minor<4)) process.exit(1)'
mkdir -p "$HOME/Applications"
bash ./build-hakimi.sh --from "$src" --no-cli --no-open --adhoc --no-overwrite --app "$dest"
codesign --verify --deep --strict "$dest"
cmp "$src/Contents/Resources/bin/language_server" "$dest/Contents/Resources/bin/language_server"
echo "安装及签名检查通过：$dest"
open -R "$dest"
