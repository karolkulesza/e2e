#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p build/WebCookies.app
cp Info.plist build/WebCookies.app/
xcrun -sdk iphonesimulator swiftc -target "$(uname -m)-apple-ios17.0-simulator" main.swift -o build/WebCookies.app/WebCookies
codesign -s - -f build/WebCookies.app
