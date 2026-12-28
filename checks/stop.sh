#!/bin/bash
# Stop the VM. Its disk is kept: `codio-tools start` continues with the same files.
source checks/lib.sh

run codio-tools stop --wait
run codio-tools status
expect "INACTIVE"
