#!/bin/bash
# امضای IPA روی مک (Xcode نصب باشد + با Apple ID در Xcode لاگین شده باشد)
# استفاده:  ./sign-ipa.sh MihanWeb-unsigned.ipa
set -e
IPA="${1:-MihanWeb-unsigned.ipa}"
if [ ! -f "$IPA" ]; then echo "❌ فایل IPA پیدا نشد — مسیر را بدهید: ./sign-ipa.sh MihanWeb-unsigned.ipa"; exit 1; fi
ID=$(security find-identity -v -p codesigning 2>/dev/null | awk '/Apple Development|Apple Distribution/{print $2; exit}')
if [ -z "$ID" ]; then echo "❌ هیچ گواهی امضا در Keychain نیست — Xcode را باز کنید، تنظیمات > Accounts > Apple ID خود را اضافه کنید و یک‌بار پروژه را بیلد بگیرید"; exit 1; fi
rm -rf signed && mkdir signed
unzip -q "$IPA" -d signed
codesign -f -s "$ID" --entitlements entitlements.plist signed/Payload/MihanWeb.app
( cd signed && zip -qr "../${IPA%.ipa}-signed.ipa" Payload )
echo "✅ خروجی: ${IPA%.ipa}-signed.ipa — نصب با Xcode (Devices and Simulators) یا Apple Configurator یا Sideloadly"
