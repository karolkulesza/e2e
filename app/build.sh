#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p build/GroupLogin.app
cp Info.plist build/GroupLogin.app/
xcrun -sdk iphonesimulator swiftc -target "$(uname -m)-apple-ios17.0-simulator" main.swift -o build/GroupLogin.app/GroupLogin \
  -Xlinker -sectcreate -Xlinker __TEXT -Xlinker __entitlements -Xlinker entitlements.plist
codesign -s - -f --entitlements entitlements.plist build/GroupLogin.app
