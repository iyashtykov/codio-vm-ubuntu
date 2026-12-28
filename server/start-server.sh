#!/bin/bash
# Copies the web server to the VM, starts it on port 3344 and waits until it answers.
# If the server is already running, does nothing.
# "start-server.sh restart" stops the running server first: use it after you edit server.py.

VM_DIR="/home/ubuntu/Desktop/codio-demo"

# Port forwarding can call this script several times in a row: run one copy at a time
exec 9> /tmp/start-server.lock
flock 9

server_answers() {
  timeout 10 codio-tools exec curl -s -m 3 http://localhost:3344/ping | grep -q pong
}

if [[ "$1" == "restart" ]]; then
  codio-tools exec pkill -f server.py
fi

server_answers && exit 0

codio-tools upload "/home/codio/workspace/server/server.py" "$VM_DIR/server.py"
codio-tools exec-async python3 "$VM_DIR/server.py"

for i in {1..20}; do
  server_answers && echo "The web server is running" && exit 0
  sleep 1
done
echo "The web server does not answer"
exit 1
