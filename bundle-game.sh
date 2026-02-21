#!/bin/bash
# bundle-game.sh - Prepares ISO files for the web loader

BOOT_ISO=$1
GAME_ISO=$2

if [ -z "$BOOT_ISO" ] || [ -z "$GAME_ISO" ]; then
    echo "Usage: ./bundle-game.sh <path_to_dsl_iso> <path_to_sc3u_iso>"
    exit 1
fi

mkdir -p docs/bundle

echo "Copying ISOs to bundle folder..."
cp "$BOOT_ISO" docs/bundle/boot.iso
cp "$GAME_ISO" docs/bundle/game.iso

echo "Generating bundle metadata..."
cat <<EOF > docs/bundle/config.json
{
    "name": "SimCity 3000 Unlimited",
    "boot": "bundle/boot.iso",
    "game": "bundle/game.iso",
    "memory": 256
}
EOF

echo "Done! Your game is now bundled in docs/bundle/"
