#!/bin/bash
# Makes a simulator on a new machine ready for tests: starts it, and the showcase in it for a first time.
# Both take minutes there, because the system reads all its parts from the disk, while Xcode waits only a
# moment for them. That is why nothing counts that goes wrong when the showcase starts for the first time.
# The machine finds its simulators only some time after its own start.
# Usage: Scripts/prepare-simulator.sh <device> <version of iOS>
set -euo pipefail
cd "$(dirname "$0")/.."

readonly DEVICE="$1" VERSION="$2"

find_simulator() {
    xcodebuild -showdestinations -project Showcase/Showcase.xcodeproj -scheme Showcase |
        sed -n "s/.* id:\([^,]*\), OS:$VERSION, name:$DEVICE }.*/\1/p" |
        sort --unique
}

start_showcase() {
    xcodebuild test \
        -project Showcase/Showcase.xcodeproj \
        -scheme Showcase \
        -destination "platform=iOS Simulator,id=$1" \
        -only-testing:ShowcaseUITests/KeyboardTests/testClosesTheKeyboard
}

until simulator="$(find_simulator)" && [[ -n "$simulator" ]]; do
    sleep 5
done

xcrun simctl bootstatus "$simulator" -b
start_showcase "$simulator" || echo "The showcase has not started at first. The tests start it again."
