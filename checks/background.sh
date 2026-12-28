#!/bin/bash
# List the background commands, stop one of them, start it again.
source checks/lib.sh

bash .guides/startup.sh > /dev/null

run codio-tools daemonized-list
expect "sync"
expect "port-forwarding"

PID=$(echo "$OUT" | grep "two-way" | grep -oE "[0-9]+" | head -1)
run codio-tools kill-daemonized "$PID"
run codio-tools daemonized-list
[[ "$OUT" != *two-way* ]] || fail "the two-way sync is still running"
echo "  OK: the two-way sync is stopped"

run codio-tools sync "$WORKSPACE/sync/two-way" "$VM_DIR/two-way"
wait_for 10 "two-way" codio-tools daemonized-list
