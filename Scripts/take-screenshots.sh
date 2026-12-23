#!/bin/bash
# Takes pictures of every example of the showcase: in light and in dark mode for the manual of the design
# system, with very large text and from right to left to see whether the components stand that.
# The pictures are in the folders Screenshots/iphone and Screenshots/ipad afterwards, with two pixels per
# point. If the simulator does not start the app in time, the script tries it once more.
# Needs a Mac with Xcode 26 or later.
# Usage: Scripts/take-screenshots.sh [iphone | ipad], by default on both devices.
set -euo pipefail
cd "$(dirname "$0")/.."

readonly IPHONE_WIDTH=402 PIXELS_PER_POINT=2

take_pictures() {
    local folder="$PWD/Screenshots/$1" device="$2"
    rm -rf "$folder"
    mkdir -p "$folder"
    TEST_RUNNER_SCREENSHOTS="$folder" xcodebuild test \
        -project Showcase/Showcase.xcodeproj \
        -scheme Showcase \
        -destination "platform=iOS Simulator,name=$device" \
        -only-testing:ShowcaseUITests/ScreenshotTests \
        -retry-tests-on-failure -test-iterations 2
}

take_pictures_on_iphone() {
    take_pictures iphone "iPhone 17"
    sips --resampleWidth $((IPHONE_WIDTH * PIXELS_PER_POINT)) Screenshots/iphone/*.png > /dev/null
}

take_pictures_on_ipad() {
    take_pictures ipad "iPad Pro 11-inch (M5)"
}

case "${1:-both}" in
    iphone) take_pictures_on_iphone ;;
    ipad) take_pictures_on_ipad ;;
    both)
        take_pictures_on_iphone
        take_pictures_on_ipad
        ;;
    *)
        echo "Usage: Scripts/take-screenshots.sh [iphone | ipad]" >&2
        exit 1
        ;;
esac
