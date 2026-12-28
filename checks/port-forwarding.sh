#!/bin/bash
# Open the web server of the VM through port 3355 of the box.
source checks/lib.sh

# Start everything again: old port forwarding answers slowly after a VM restart
codio-tools kill-all-daemonized > /dev/null
bash .guides/startup.sh > /dev/null

run codio-tools start --wait
run bash server/start-server.sh

wait_for 60 "pong" curl -s -m 5 http://localhost:3355/ping
run curl -s -m 5 http://localhost:3355/hello/codio
expect "Hello, codio"
