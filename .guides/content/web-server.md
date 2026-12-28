A web server in the VM listens on port 3344. Port forwarding makes it available as port 3355 of the box, so it opens in a Codio preview:

```
codio-tools port-forwarding 3355 3344 "bash /home/codio/workspace/server/start-server.sh"
```

1. The browser opens port 3355 of the box.
2. If the VM is not running, `codio-tools` starts it. The page shows "VM starting, please wait." and reloads by itself.
3. On the first connection the last argument is executed: `start-server.sh` copies `server/server.py` to the VM and starts it.
4. The answer comes from the VM.

The terminal under the preview runs `.guides/startup.sh`, so port forwarding is on. If the preview shows "502 Bad Gateway" or "504 Gateway Timeout", or "VM starting, please wait." for more than a minute, reload it: a request sent while the web server is still starting may get no answer.

**Try it:** change a text in [server/server.py](open_file server/server.py), choose **Restart the web server in the VM** in the Run menu (top bar) and reload the preview.

**Good to know:** an open preview of this page starts the VM again after you stop it.

{Check It!|assessment}(test-port-forwarding)
