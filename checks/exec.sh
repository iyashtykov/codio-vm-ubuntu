#!/bin/bash
# Run commands inside the VM: wait for the output, or start and forget.
source checks/lib.sh

run codio-tools exec uname -a
expect "Linux"

# exec-async does not wait for the command: it prints "done!" at once
echo "exec-async test" > /tmp/async.txt
codio-tools upload /tmp/async.txt "$VM_DIR/async.txt" > /dev/null
run codio-tools exec-async bash -c "sleep 3; echo finished > $VM_DIR/async.txt"
expect "done!"
wait_for 30 "finished" vm_cat "$VM_DIR/async.txt"
