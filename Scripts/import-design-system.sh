#!/bin/bash
# Brings the tokens, the symbols and the ring of the logo from the design system into the library.
# The design system lies beside this repository, or in the folder that the first argument names.
set -euo pipefail
cd "$(dirname "$0")/.."

swift run --package-path Tools import-design-system "$@"
