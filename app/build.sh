#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p build/MenuLab.app
cp Info.plist build/MenuLab.app/
xcrun -sdk iphonesimulator swiftc -parse-as-library -target "$(uname -m)-apple-ios17.0-simulator" main.swift -o build/MenuLab.app/MenuLab
codesign -s - -f build/MenuLab.app
