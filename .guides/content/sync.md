`sync` runs in the background and copies every change.

| Command | Changes in the box | Changes in the VM |
|---|---|---|
| `codio-tools sync <box path> <VM path>` | go to the VM | go to the box |
| `codio-tools sync --one-way <box path> <VM path>` | go to the VM | stay in the VM |

`.guides/startup.sh` has started both:

- `sync/two-way` in the box ↔ `codio-demo/two-way` on the VM desktop
- `sync/one-way` in the box → `codio-demo/one-way` on the VM desktop

**Try it:** edit `notes.txt` in the tab next to **VM**, then open it in the VM. Change it in the VM and look at the tab again.

**Good to know**

- When sync starts, the box wins: files that exist only in the VM folder are deleted. Use a separate folder for sync.
- `.codio-sync-ignore` in the project root lists files to skip, with the `.gitignore` syntax. Here it is `*.log`.
- A second sync with the same box path or the same VM path does not start, and there is no message about it.

{Check It!|assessment}(test-sync-two-way)

{Check It!|assessment}(test-sync-one-way)

### Background commands

`sync` and `port-forwarding` keep running after the project restarts.

| Command | What it does |
|---|---|
| `codio-tools daemonized-list` | Shows them with their process ids |
| `codio-tools kill-daemonized <pid>` | Stops one |
| `codio-tools kill-all-daemonized` | Stops all |

{Check It!|assessment}(test-background)

{Check It!|assessment}(test-daemonized-list)

{Check It!|assessment}(test-kill-all-daemonized)
