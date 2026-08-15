#!/bin/bash
# Fix CentOS 7 DNS and repositories for VMs without internet access to mirrorlist
# This script is called after SSH key setup to enable package installation

vm_addr=$1
vm_passwd=$2

# Add Google DNS if not already present
sshpass -p ${vm_passwd} ssh -o StrictHostKeyChecking=no root@${vm_addr} "grep -q '8.8.8.8' /etc/resolv.conf || echo 'nameserver 8.8.8.8' >> /etc/resolv.conf" &> /dev/null

# Fix CentOS 7 EOL repos - switch from mirrorlist to vault.centos.org
sshpass -p ${vm_passwd} ssh -o StrictHostKeyChecking=no root@${vm_addr} "
if [ -f /etc/centos-release ]; then
    sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-*.repo 2>/dev/null
    sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*.repo 2>/dev/null
fi
" &> /dev/null
