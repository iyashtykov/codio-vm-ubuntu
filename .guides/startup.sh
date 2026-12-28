#!/bin/bash
# Starts the background commands of this project. Safe to run again.
# Page 1 of the guide runs it. In a stack with "Autostart Support" (Tools > Install Software)
# it also runs every time the project starts.

WORKSPACE="/home/codio/workspace"
VM_DIR="/home/ubuntu/Desktop/codio-demo"

# A sync can stop copying after the VM restarts: stop the old ones and start them again
for pid in $(codio-tools daemonized-list | awk -F'|' '$3 ~ /^ *sync *$/ {print $2}'); do
  codio-tools kill-daemonized "$pid"
done

# Changes go both ways: box <-> VM
codio-tools sync "$WORKSPACE/sync/two-way" "$VM_DIR/two-way"

# Changes go only from the box to the VM
codio-tools sync --one-way "$WORKSPACE/sync/one-way" "$VM_DIR/one-way"

# Port 3355 of the box -> port 3344 of the VM.
# The first connection to port 3355 starts the VM if it is not running, then runs start-server.sh.
if ! codio-tools daemonized-list | grep -q port-forwarding; then
  codio-tools port-forwarding 3355 3344 "bash $WORKSPACE/server/start-server.sh"
fi

sleep 1
codio-tools daemonized-list
