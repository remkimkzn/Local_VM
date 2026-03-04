#!/bin/bash

virt-install \
  --name master \
  --ram 3100 \
  --vcpus 2 \
  --disk path=/Pool_VM/Master/debian-13-genericcloud-amd64.qcow2,format=qcow2,bus=virtio \
  --disk path=/Pool_VM/Master/user-data.iso,device=cdrom,readonly=on \
  --network network=rem_net \
  --import \
  --noautoconsole \
  --os-variant linux2024 \
  --connect qemu:///system
