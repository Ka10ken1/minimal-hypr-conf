#!/bin/bash
VM_NAME="billgates"

VM_STATE=$(virsh --connect qemu:///system domstate "$VM_NAME" 2>/dev/null)

if [ "$VM_STATE" != "running" ]; then
    echo "Starting VM $VM_NAME..."
    virsh --connect qemu:///system start "$VM_NAME"
    sleep 2
else
    echo "VM $VM_NAME is already running."
fi

virt-viewer --connect qemu:///system "$VM_NAME"
