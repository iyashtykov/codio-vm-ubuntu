#!/bin/bash
# sync: a change on either side appears on the other side.
source checks/lib.sh

# If this sync is already running, the second one does not start
codio-tools sync "$WORKSPACE/sync/two-way" "$VM_DIR/two-way"

TEXT="from the box $RANDOM"
echo "$TEXT" > "$WORKSPACE/sync/two-way/from-box.txt"
echo "Changed in the box: sync/two-way/from-box.txt"
wait_for 40 "$TEXT" vm_cat "$VM_DIR/two-way/from-box.txt"

TEXT="from the VM $RANDOM"
echo "$TEXT" > /tmp/from-vm.txt
codio-tools upload /tmp/from-vm.txt "$VM_DIR/two-way/from-vm.txt" > /dev/null
echo "Changed in the VM: two-way/from-vm.txt"
wait_for 40 "$TEXT" cat "$WORKSPACE/sync/two-way/from-vm.txt"
