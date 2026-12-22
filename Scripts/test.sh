#!/bin/bash
# Runs the tests of the library and of the showcase in a simulator. Needs a Mac with Xcode 26 or later.
# Usage: Scripts/test.sh [device] [version of iOS], by default an iPhone 17 with the latest version.
set -euo pipefail
cd "$(dirname "$0")/.."

xcodebuild test \
    -project Showcase/Showcase.xcodeproj \
    -scheme Showcase \
    -destination "platform=iOS Simulator,name=${1:-iPhone 17},OS=${2:-latest}"
