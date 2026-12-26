#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p build/ButtonLab.app
cp Info.plist build/ButtonLab.app/
xcrun -sdk iphonesimulator swiftc -parse-as-library -target "$(uname -m)-apple-ios17.0-simulator" main.swift -o build/ButtonLab.app/ButtonLab
codesign -s - -f build/ButtonLab.app
