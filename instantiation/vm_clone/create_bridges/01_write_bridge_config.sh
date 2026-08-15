#!/bin/bash

bridge_id=$1
bridge_addr=$2

# Create bridge using ip commands (works on modern Linux systems)
bridge_name="br${bridge_id}"

# Check if bridge already exists
if ip link show "$bridge_name" &>/dev/null; then
    echo "Bridge $bridge_name already exists, skipping creation"
else
    # Create the bridge
    ip link add name "$bridge_name" type bridge
    ip addr add "${bridge_addr}/24" dev "$bridge_name"
    ip link set "$bridge_name" up
    echo "Bridge $bridge_name created with address ${bridge_addr}"
fi
