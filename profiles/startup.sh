#! /bin/bash
sudo rc-service docker stop
sudo mount -t cgroup2 none /sys/fs/cgroup
sudo rc-service docker start
