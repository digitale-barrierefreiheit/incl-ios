#!/bin/bash
# Starts a simulator on a new machine and waits until it is ready. Its first start takes minutes, while
# Xcode gives a test only five of them to begin. The machine finds its simulators only some time after its
# own start.
# Usage: Scripts/start-simulator.sh <device> <version of iOS>
set -euo pipefail
cd "$(dirname "$0")/.."

readonly DEVICE="$1" VERSION="$2"

find_simulator() {
    xcodebuild -showdestinations -project Showcase/Showcase.xcodeproj -scheme Showcase |
        sed -n "s/.* id:\([^,]*\), OS:$VERSION, name:$DEVICE }.*/\1/p" |
        sort --unique
}

until simulator="$(find_simulator)" && [[ -n "$simulator" ]]; do
    sleep 5
done

xcrun simctl bootstatus "$simulator" -b
