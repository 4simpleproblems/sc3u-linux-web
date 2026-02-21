#!/bin/sh
set -e

# Create docs directory if it doesn't exist
mkdir -p docs/bios

echo "Downloading v86 files..."

# Download libv86.js
curl -L -o docs/libv86.js https://copy.sh/v86/build/libv86.js

# Download v86.wasm
curl -L -o docs/v86.wasm https://copy.sh/v86/build/v86.wasm

# Download BIOS files from github raw
echo "Downloading BIOS files..."
curl -L -o docs/bios/seabios.bin https://raw.githubusercontent.com/copy/v86/master/bios/seabios.bin
curl -L -o docs/bios/vgabios.bin https://raw.githubusercontent.com/copy/v86/master/bios/vgabios.bin

echo "Download complete. Files are in docs/"
