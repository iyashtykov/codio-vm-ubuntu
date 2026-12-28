#!/bin/bash
# Start the VM if needed, then ask for its status, IP and host name.
source checks/lib.sh

run codio-tools start --wait
run codio-tools status
expect "RUNNING"

wait_for 120 "pong" codio-tools ping

run codio-tools get-ip
[[ "$OUT" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "not an IP address"

run codio-tools get-host-name
[[ -n "$OUT" && "$OUT" != *error* ]] || fail "no host name"

run codio-tools get-project-info
expect "project.id"
