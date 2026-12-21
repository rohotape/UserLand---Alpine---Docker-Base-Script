#!/usr/bin/env bash

echo "//////////////////////////////////////////////////////////"
echo "/////               START RESTORE SCRIPT             /////"

cd $HOME
mkdir -p "$HOME/setup_scripts/"
sudo cp -R /sdcard/ALPINE_VM/profiles/. "$HOME"
sudo cp -R /sdcard/ALPINE_VM/setup_scripts/. "$HOME/setup_scripts/"

sudo chown -R userland:userland /home/userland/.
sudo chmod +x "$HOME/setup_scripts/" -R
. "$HOME/setup_scripts/setup_00.sh"

echo "/////               STOP RESTORE SCRIPT              /////"
echo "//////////////////////////////////////////////////////////"
