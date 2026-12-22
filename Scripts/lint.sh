#!/bin/bash
# Checks the format and the style of all Swift code. With the option --fix, it corrects the format first.
# Needs Swift 6.4 or later, from Xcode or from the container swift:6.4-noble.
set -euo pipefail
cd "$(dirname "$0")/.."

code=(Package.swift Showcase Sources Tests Tools/Package.swift Tools/Sources Tools/Tests)

if [[ "${1:-}" == --fix ]]; then
    swift format --in-place --recursive "${code[@]}"
fi

swift format lint --strict --recursive "${code[@]}"
swift package --package-path Tools --allow-writing-to-package-directory \
    swiftlint --config "$PWD/.swiftlint.yml" --quiet
