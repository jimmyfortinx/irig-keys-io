#!/bin/sh
# Install the iRig Keys I/O control surface script for GarageBand / Logic Pro.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
dest="$HOME/Music/Audio Music Apps/MIDI Device Scripts/IK Multimedia"
mkdir -p "$dest"
cp -R "$here/MIDI Device Scripts/IK Multimedia/" "$dest/"
echo "Installed to: $dest"
echo "Restart GarageBand, then click 'Auto Assign' (or GarageBand > Settings > Audio/MIDI)."
