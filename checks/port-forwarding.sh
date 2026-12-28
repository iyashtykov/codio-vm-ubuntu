#!/bin/bash
# Open the web server of the VM through port 3355 of the box.
source checks/lib.sh

bash .guides/startup.sh > /dev/null

# The first request starts the VM and the web server, so it can take a few minutes
wait_for 200 "pong" curl -s http://localhost:3355/ping

run curl -s http://localhost:3355/hello/codio
expect "Hello, codio"
