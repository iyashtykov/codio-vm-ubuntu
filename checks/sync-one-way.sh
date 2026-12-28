#!/bin/bash
# sync --one-way: only box -> VM. Files listed in .codio-sync-ignore are skipped.
source checks/lib.sh

# If this sync is already running, the second one does not start
codio-tools sync --one-way "$WORKSPACE/sync/one-way" "$VM_DIR/one-way"

TEXT="from the box $RANDOM"
echo "$TEXT" > "$WORKSPACE/sync/one-way/ignored.log"
echo "$TEXT" > "$WORKSPACE/sync/one-way/from-box.txt"
echo "Changed in the box: from-box.txt and ignored.log in sync/one-way"
wait_for 40 "$TEXT" vm_cat "$VM_DIR/one-way/from-box.txt"

echo "test" > /tmp/from-vm.txt
codio-tools upload /tmp/from-vm.txt "$VM_DIR/one-way/from-vm.txt" > /dev/null
echo "Added in the VM: one-way/from-vm.txt"
sleep 10

[[ "$(vm_cat "$VM_DIR/one-way/ignored.log")" != *"$TEXT"* ]] || fail "ignored.log was copied to the VM"
echo "  OK: ignored.log is not in the VM (*.log is in .codio-sync-ignore)"
[[ ! -e "$WORKSPACE/sync/one-way/from-vm.txt" ]] || fail "from-vm.txt was copied to the box"
echo "  OK: from-vm.txt did not come back to the box"
