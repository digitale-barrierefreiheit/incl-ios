#!/bin/bash
# Takes a picture of every example of the showcase in light and in dark mode, for the manual of the
# design system. The pictures are in the folders Screenshots/iphone and Screenshots/ipad afterwards.
# Needs a Mac with Xcode 26 or later.
set -euo pipefail
cd "$(dirname "$0")/.."

take_pictures() {
    local folder="$PWD/Screenshots/$1" device="$2"
    rm -rf "$folder"
    mkdir -p "$folder"
    TEST_RUNNER_SCREENSHOTS="$folder" xcodebuild test \
        -project Showcase/Showcase.xcodeproj \
        -scheme Showcase \
        -destination "platform=iOS Simulator,name=$device" \
        -only-testing:ShowcaseUITests/ScreenshotTests
}

take_pictures iphone "iPhone 17"
take_pictures ipad "iPad Pro 11-inch (M5)"
