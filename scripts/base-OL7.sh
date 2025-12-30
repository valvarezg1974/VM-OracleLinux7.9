#!/bin/bash

sudo sed -i "s/^.*requiretty/#Defaults requiretty/" /etc/sudoers

sudo yum install -y yum-utils
sudo yum-config-manager --enable ol7_UEKR6
sudo yum-config-manager --enable ol7_latest
sudo yum clean all
sudo yum makecache

sudo yum install -y gcc make gcc-c++ perl grub2-tools net-tools
sudo yum install -y  kernel-uek kernel-uek-devel-$(uname -r) kernel-uek-headers-$(uname -r) gcc make perl dkms elfutils-libelf-devel

sudo yum -y install elfutils-libelf-devel libX11 libXt libXext libXmu
sudo yum update -y

#sudo /sbin/rcvboxadd setup
#sudo reboot

#sudo systemctl reboot -i
#sudo yum groupinstall -y "Development Tools"

