#!/usr/bin/env bash
set -euo pipefail

echo "1/5 Bagimliliklar yukleniyor..."
npm install --legacy-peer-deps

echo "2/5 Web derlemesi aliniyor (dist/)..."
npm run build

if [ ! -d "ios" ]; then
  echo "3/5 Capacitor iOS projesi olusturuluyor..."
  npx cap add ios
fi

echo "4/5 Web varliklari iOS projesine eszamanlaniyor..."
npx cap sync ios

echo "5/5 Imzasiz (unsigned) IPA arsivi olusturuluyor..."
cd ios/App
if [ -d "App.xcworkspace" ]; then
  TARGET_FLAG="-workspace App.xcworkspace"
else
  TARGET_FLAG="-project App.xcodeproj"
fi

xcodebuild $TARGET_FLAG \
  -scheme App \
  -configuration Release \
  -sdk iphoneos \
  -archivePath build/Uyanik.xcarchive \
  CODE_SIGN_IDENTITY="" \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGNING_ALLOWED=NO \
  archive

rm -rf build/Payload build/Uyanik-unsigned.ipa
mkdir -p build/Payload
cp -r build/Uyanik.xcarchive/Products/Applications/App.app build/Payload/
cd build && zip -r Uyanik-unsigned.ipa Payload

echo ""
echo "IPA hazir! Dosya konumu:"
echo "  ios/App/build/Uyanik-unsigned.ipa"
echo "Imzali App Store / TestFlight IPA icin: npx cap open ios"
