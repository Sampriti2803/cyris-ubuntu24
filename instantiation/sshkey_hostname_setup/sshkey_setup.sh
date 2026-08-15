#!/bin/bash

vm_addr=$1
vm_passwd=$2
mstnode_account=$3

# Clear old ssh keys from base VM if they exist
ssh-keygen -f "/home/${mstnode_account}/.ssh/known_hosts" -R ${vm_addr} > /dev/null 2>&1
ssh-keygen -f "/root/.ssh/known_hosts" -R ${vm_addr} > /dev/null 2>&1

# Copy new ssh key to base VM for both the user and root
# NOTE: We are sending both stdout and stderr to /dev/null via the '&>' redirector
#       to get rid of INFO messages, but this may cause actual errors to be hidden

# Copy user's SSH key
# When running with sudo, ssh-copy-id uses root's key, so we explicitly copy the user's key
if [ -f /home/${mstnode_account}/.ssh/id_rsa.pub ]; then
    USER_KEY=$(cat /home/${mstnode_account}/.ssh/id_rsa.pub)
    sshpass -p ${vm_passwd} ssh -o StrictHostKeyChecking=no root@${vm_addr} "mkdir -p ~/.ssh && chmod 700 ~/.ssh && echo '${USER_KEY}' >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys" &> /dev/null
fi

# Also copy root's SSH key (for when CyRIS runs with sudo)
if [ -f /root/.ssh/id_rsa.pub ]; then
    ROOT_KEY=$(cat /root/.ssh/id_rsa.pub)
    sshpass -p ${vm_passwd} ssh -o StrictHostKeyChecking=no root@${vm_addr} "mkdir -p ~/.ssh && echo '${ROOT_KEY}' >> ~/.ssh/authorized_keys" &> /dev/null
fi

# Fix CentOS 7 DNS and EOL repos automatically
SCRIPT_DIR="$(dirname "$0")"
if [ -f "${SCRIPT_DIR}/fix_centos_repos.sh" ]; then
    "${SCRIPT_DIR}/fix_centos_repos.sh" ${vm_addr} ${vm_passwd}
fi
