#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p build/CookieApp.app
cp Info.plist build/CookieApp.app/
xcrun -sdk iphonesimulator swiftc -target "$(uname -m)-apple-ios17.0-simulator" main.swift -o build/CookieApp.app/CookieApp
codesign -s - -f build/CookieApp.app
