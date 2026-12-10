#!/bin/sh
set -eu

attempt=0
while [ "$attempt" -lt 30 ]; do
  if [ -d /sys/class/net/br0 ] &&
     [ -e /sys/class/net/dut1eth1/master ] &&
     [ -e /sys/class/net/dut2eth1/master ]; then
    break
  fi
  attempt=$((attempt + 1))
  sleep 1
done

if [ "$attempt" -eq 30 ]; then
  echo "Bridge br0 or its DUT ports did not become ready" >&2
  exit 1
fi

ip link set br0 type bridge vlan_filtering 1
bridge vlan del dev dut1eth1 vid 1
bridge vlan del dev dut2eth1 vid 1
bridge vlan add dev dut1eth1 vid 10
bridge vlan add dev dut1eth1 vid 20
bridge vlan add dev dut2eth1 vid 10
bridge vlan add dev dut2eth1 vid 20
