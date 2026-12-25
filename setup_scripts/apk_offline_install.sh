#! /usr/bin/env bash

#echo "//////////////////////////////////////////////////////////"
echo "/////               START APK OFFLINE CHECK          /////"
# 2. Install required packages (Offline archive first, online fallback)
OFFLINE_TAR="$HOME/offline-apks.tar.gz"
SHARED_TAR="/storage/internal/Download/offline-apks.tar.gz"
OFFLINE_DIR="$HOME/offline-apks"

# Check Android shared storage if the tarball isn't in ~ yet
if [ ! -f "$OFFLINE_TAR" ] && [ -f "$SHARED_TAR" ]; then
    OFFLINE_TAR="$SHARED_TAR"
fi

echo $OFFLINE_TAR

if [ -f "$OFFLINE_TAR" ]; then
    echo "Found $OFFLINE_TAR — extracting and installing offline..."
    mkdir -p "$OFFLINE_DIR"
    tar -xzf "$OFFLINE_TAR" -C "$HOME"
    sudo apk add --allow-untrusted "$OFFLINE_DIR"/*.apk
elif [ -d "$OFFLINE_DIR" ] && ls "$OFFLINE_DIR"/*.apk >/dev/null 2>&1; then
    echo "Found extracted $OFFLINE_DIR — installing offline..."
    sudo apk add --allow-untrusted "$OFFLINE_DIR"/*.apk
else
    echo "No offline archive found — installing from online repositories..."
    sudo apk update
    sudo apk add util-linux-misc openrc docker docker-cli-compose alpine-conf vim nano shadow shadow-login nftables git openssl
fi

echo "///// STOP APK OFFLINE CHECK "
