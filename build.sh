#!/bin/sh
# Builds dist/<id>-<version>.mod.zip with mod-manifest.json at the zip root.
set -eu
cd "$(dirname "$0")"
id=$(python3 -c "import json; print(json.load(open('mod-manifest.json'))['id'])")
version=$(python3 -c "import json; print(json.load(open('mod-manifest.json'))['version'])")
out="dist/$id-$version.mod.zip"
mkdir -p dist
rm -f "$out"
zip -r -q "$out" mod-manifest.json content
echo "$out"
