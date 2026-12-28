#!/bin/bash
# Copies the web server to the VM and starts it there on port 3344.

VM_DIR="/home/ubuntu/Desktop/codio-demo"

codio-tools upload "/home/codio/workspace/server/server.py" "$VM_DIR/server.py"
codio-tools exec pkill -f server.py   # stop the previous copy, if there is one
codio-tools exec-async python3 "$VM_DIR/server.py"
