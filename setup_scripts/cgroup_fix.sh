#!/usr/bin/env bash

echo "//////////////////////////////////////////////////////////"
echo "/////               START CGROUP FIX                 /////"

# 4. Mount cgroup2 if not already mounted
sudo mkdir -p /sys/fs/cgroup
if ! mountpoint -q /sys/fs/cgroup; then
    sudo mount -t cgroup2 none /sys/fs/cgroup
fi

echo "/////               STOP CGROUP FIX                 /////"
