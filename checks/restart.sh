#!/bin/bash
# Stop the VM and start it again. Files on its disk stay.
source checks/lib.sh

run codio-tools restart --wait
run codio-tools status
expect "RUNNING"
wait_for 120 "pong" codio-tools ping
