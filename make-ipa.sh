#!/usr/bin/env bash
# 在 Mac 上一键出 ipa（未签名，用 Sideloadly / AltStore 签名安装）
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "未检测到 xcodegen，正在安装…"
  brew install xcodegen
fi

xcodegen generate

xcodebuild \
  -project GACHondaWidget.xcodeproj \
  -scheme GACHondaWidget \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  build

rm -rf Payload
mkdir -p Payload
cp -R build/Build/Products/Release-iphoneos/GACHondaWidget.app Payload/
rm -f GACHondaWidget.ipa
zip -qry GACHondaWidget.ipa Payload

echo ""
echo "完成：$(pwd)/GACHondaWidget.ipa"
