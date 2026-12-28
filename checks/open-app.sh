#!/bin/bash
# Open Chrome on the VM desktop: watch the VM tab.
source checks/lib.sh

run codio-tools exec-async /usr/bin/google-chrome-stable https://example.com
wait_for 30 "chrome" codio-tools exec pgrep -af chrome
