#!/bin/bash
# Oracle Linux 7 - VirtualBox Guest Additions Fix Script

set -e

echo "=== Step 1: Check running kernel ==="
KERNEL=$(uname -r)
echo "Running kernel: $KERNEL"

echo "=== Step 2: Enable UEK repos and update metadata ==="
sudo yum install -y yum-utils
sudo yum-config-manager --enable ol7_UEKR6
sudo yum-config-manager --enable ol7_latest
sudo yum clean all
sudo yum makecache

echo "=== Step 3: Install headers and dev tools ==="
sudo yum install -y gcc make perl dkms \
  kernel-uek-devel-$KERNEL \
  kernel-uek-headers-$KERNEL || {
    echo "Exact headers not found, installing latest UEK kernel and headers..."
    sudo yum install -y kernel-uek kernel-uek-devel kernel-uek-headers
    echo "Reboot required to load new kernel. Please reboot and rerun this script."
    exit 1
}

echo "=== Step 4: Rebuild Guest Additions ==="
sudo /sbin/rcvboxadd setup

echo "=== Step 5: Load modules ==="
sudo modprobe vboxguest
sudo modprobe vboxsf

echo "=== Step 6: Verify installation ==="
echo "Guest Additions version:"
VBoxService --version

echo "Loaded kernel modules:"
lsmod | grep vbox

echo "Check /vagrant mount:"
mount | grep vagrant || echo "/vagrant not mounted yet, Vagrant reload may be required."

echo "=== DONE: Guest Additions rebuilt successfully ==="