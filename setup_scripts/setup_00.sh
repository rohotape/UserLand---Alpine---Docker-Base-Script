#!/usr/bin/env bash

echo "//////////////////////////////////////////////////////////"
echo "/////               START SETUP_00.SH                /////"

# 0. HOUSE KEEPING - VARS
echo " ----- HOUSE KEEPING "
OFFLINE_TAR="$HOME/offline-apks.tar.gz"
SHARED_TAR="/storage/internal/Download/offline-apks.tar.gz"
OFFLINE_DIR="$HOME/offline-apks"
APK_OL_SCRIPT="$HOME/setup_scripts/apk_offline_install.sh"
TEST_SCRIPT="$HOME/setup_scripts/final_test.sh"
echo "$APK_OL_SCRIPT"

# 1. Configure persistent Bash history (only runs if executed in Bash)
echo " ----- BASH HISTORY "

if [ -n "$BASH_VERSION" ]; then
    shopt -s histappend
    export PROMPT_COMMAND="history -a; history -n"
    
    # Persist these history settings in ~/.bashrc if not already present
    if ! grep -q "shopt -s histappend" "$HOME/.bashrc" 2>/dev/null; then
        cat <<'EOF' >> "$HOME/.bashrc"

# Persistent shell history across sessions
shopt -s histappend
export PROMPT_COMMAND="history -a; history -n"
EOF
    fi
fi

echo " ----- CHECKING FOR $OFFLINE_TAR "
if [ ! -f "$OFFLINE_TAR" ] && [ -f "$SHARED_TAR" ]; then
    OFFLINE_TAR="$SHARED_TAR"
fi


# 2. Update package index and install required packages
# Note: 'shadow' is included alongside 'shadow-login' because 'usermod' lives in 'shadow'
. "$APK_OL_SCRIPT"

# 3. Initialize OpenRC runlevel directories
sudo mkdir -p /run/openrc
sudo touch /run/openrc/softlevel

# 4. Mount cgroup2 if not already mounted
. "$HOME/setup_scripts/cgroup_fix.sh"
#sudo mkdir -p /sys/fs/cgroup
#if ! mountpoint -q /sys/fs/cgroup; then
#    sudo mount -t cgroup2 none /sys/fs/cgroup
#fi

# 5. Network setup (interactive prompt via setup-interfaces)
# Note: On Alpine, the command is 'setup-interfaces' rather than 'setup-network'
if [ ! -f /etc/network/interfaces ]; then
#    sudo setup-interfaces -a
#    sudo setup-interfaces -a -r
    sudo setup-interfaces -i < ~/setup_scripts/interfaces.bak
#    sudo setup-interfaces
fi
sudo rc-service networking start
sleep 3
sudo rc-update add networking boot

# 6. Add current user to the docker group
sudo usermod -aG docker "$USER"

# 7. Switch active group to docker (launches a new interactive subshell)
# Note: Do not run 'newgrp' with sudo, or it will switch you into a root shell
exec newgrp docker
sleep 3
. "$TEST_SCRIPT"

#sudo rc-service networking restart
#sudo rc-service docker restart
#docker run --rm hello-world

