#!/bin/bash

# This script is for preparing host Ubuntu Server (20.04/22.04/24.04) ready for CyRIS.

sudo apt-get update

# 1. Install kvm.
sudo apt-get install -y qemu-kvm libvirt-daemon-system libvirt-clients virtinst bridge-utils

# 2. Install virt-manager.
sudo apt-get install -y virt-manager

# 3. Install pip.
sudo apt-get install -y python3-pip

# 4. Install python-paramiko.
sudo apt-get install -y python3-paramiko

# 5. Install tcpreplay.
sudo apt-get install -y tcpreplay

# 6. Install wireshark.
sudo apt-get install -y wireshark

# 7. Install sshpass.
sudo apt-get install -y sshpass

# 8. Install pssh.
sudo apt-get install -y pssh

# 9. Install yaml for python.
sudo apt-get install -y python3-yaml

# 10. Install scapy for python.
sudo apt-get install -y python3-scapy

# 11. Install sendemail
sudo apt-get install -y sendemail

# 12. ssh-copy-id to itself and other hosts.
ssh-copy-id localhost

# 13. Other Python 3 packages
sudo apt-get install -y python3-psutil
