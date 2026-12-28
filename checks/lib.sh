# Helpers for the scripts in this folder. Loaded with: source checks/lib.sh

WORKSPACE="/home/codio/workspace"
VM_DIR="/home/ubuntu/Desktop/codio-demo"

# Print a command, run it, keep its output in $OUT.
# sed removes the "Starting: ..." animation and progress bars.
run() {
  echo "\$ $*"
  OUT=$("$@" 2>&1 | sed -E 's/\x1b\[[0-9;?]*[A-Za-z]//g; s/(Starting|Restarting|Stopping|Terminating): \.*//g; s/^[#.]{10,}$//' | tr -d '\r' | sed '/^ *$/d')
  echo "$OUT"
}

# Why the checks read the output: `codio-tools exec` exits with code 0
# even when the command fails inside the VM (it prints "err: ..." instead).
expect() {
  if [[ "$OUT" == *"$1"* ]]; then echo "  OK: found \"$1\""; else fail "expected \"$1\""; fi
}

fail() {
  echo "  FAILED: $1"
  exit 1
}

# Print a file of the VM: vm_cat "$VM_DIR/file.txt"
vm_cat() {
  timeout 20 codio-tools exec cat "$1" 2>&1
}

# Wait until a command prints a text: wait_for <seconds> <text> <command...>
wait_for() {
  local seconds=$1 text=$2; shift 2
  local end=$((SECONDS + seconds))
  while (( SECONDS < end )); do
    if [[ "$("$@" 2>&1)" == *"$text"* ]]; then echo "  OK: \"$text\" after waiting"; return; fi
    sleep 2
  done
  fail "no \"$text\" from \"$*\" in $seconds seconds"
}
