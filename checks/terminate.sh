#!/bin/bash
# Delete the VM with its disk. The next start creates a new, clean VM.
source checks/lib.sh

run codio-tools terminate
wait_for 240 "INACTIVE" codio-tools status
