#!/usr/bin/env bash
# Print the CHANGELOG.md section for a version, e.g. `scripts/release-notes.sh 0.1.2`.
# Exits non-zero if the version has no entry.
set -euo pipefail

VERSION="${1:?usage: release-notes.sh X.Y.Z}"
CHANGELOG="$(cd "$(dirname "$0")/.." && pwd)/CHANGELOG.md"

NOTES="$(awk -v v="$VERSION" '
    /^## \[/ { if (found) exit; if (index($0, "## [" v "]") == 1) { found = 1; next } }
    /^\[[^]]+\]: / { if (found) exit }
    found { print }
' "$CHANGELOG" | sed -e '/./,$!d')"

if [ -z "$NOTES" ]; then
    echo "No CHANGELOG.md entry for $VERSION" >&2
    exit 1
fi

printf '%s\n' "$NOTES"
