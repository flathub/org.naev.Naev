#!/bin/bash
# Regenerates cargo-sources.json from the Cargo.lock of the naev release the manifest builds.
# Usage: ./gen-sources.sh
# Needs python3 with aiohttp and tomlkit.

set -euo pipefail

GENERATOR="flatpak-builder-tools/cargo/flatpak-cargo-generator.py"

if [ ! -f "$GENERATOR" ]; then
    echo "Error: $GENERATOR not found. Run: git submodule update --init" >&2
    exit 1
fi

TAG=$(sed -n 's|.*codeberg.org/naev/naev/releases/download/\([^/]*\)/.*|\1|p' org.naev.Naev.yaml)
LOCK=$(mktemp)
trap 'rm -f "$LOCK"' EXIT

curl -fsSL --retry 3 -o "$LOCK" "https://codeberg.org/naev/naev/raw/tag/$TAG/Cargo.lock"
python3 "$GENERATOR" "$LOCK" -o cargo-sources.json
echo "Generated cargo-sources.json for naev $TAG"
