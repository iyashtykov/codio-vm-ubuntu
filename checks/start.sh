#!/bin/bash
# Start the VM and wait until it is running.
source checks/lib.sh

run codio-tools start --wait
run codio-tools status
expect "RUNNING"
