#!/bin/sh

FLUTTER_VERSION=3.32.8

fvm install ${FLUTTER_VERSION}
fvm use ${FLUTTER_VERSION} --force
fvm flutter clean
fvm flutter pub get
# fvm flutter precache --ios

cd ios
rm Podfile.lock
pod install
# pod update
