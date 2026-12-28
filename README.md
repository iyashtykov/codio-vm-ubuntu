# codio-tools with a Ubuntu VM: example

A Codio assignment that shows how to control a Ubuntu virtual machine (VM) from a Codio project with
`codio-tools`: run commands, copy and sync files, open a web server of the VM, stop and terminate the VM.
Every topic is a guide page with a short explanation and **Check It** buttons. There are two kinds of buttons:

- **one command**: runs a single `codio-tools` command and shows its output, for example `codio-tools status`;
- **check**: runs a script from `checks/` and fails if the result is wrong, for example if a synced file did not arrive.

The same example for Windows: https://github.com/iyashtykov/codio-vm-windows

## Import

1. Course → **Virtual Machine** tab → enable → **Standalone VM → Ubuntu → Ubuntu Codio AMI → 8 GB memory**.
   VMs must be enabled for the organization.
2. **Edit Assignments → Add Assignment → Import → Git URL** with this repository's URL.
   Any stack works, Empty Stack too.
   In a stack with **Autostart Support** (**Tools → Install Software**) `.guides/startup.sh` also runs by itself
   every time the project starts.
3. Open the assignment and go through the pages from the first one: it starts sync and port forwarding. At the end run **Terminate the VM** on the last page:
   a stopped VM still costs money.

## Files

| Path | What it is |
|---|---|
| `.guides/startup.sh` | Starts two syncs and port forwarding. Page 1 runs it in the terminal |
| `.guides/content/` | Guide pages |
| `.guides/assessments/` | The **Check It** buttons; `command` in each file is what the button runs |
| `checks/` | One script per topic; `lib.sh` has the helpers |
| `server/` | A small web server (a Python script) that runs in the VM, and `start-server.sh` that starts it |
| `sync/two-way/`, `sync/one-way/` | Folders synced with `codio-demo` on the VM desktop |
| `.codio-sync-ignore` | Files that sync skips |
| `.codio` | Run and Preview menus |

## Commands

| Command | Page | Check with a script |
|---|---|---|
| `start`, `status`, `ping`, `get-ip`, `get-host-name`, `get-project-info` | 1 | `test-vm-info` |
| `exec`, `exec-async` | 2 | `test-exec`, `test-open-app` |
| `upload`, `download` | 3 | `test-upload-download` |
| `sync`, `sync --one-way`, `.codio-sync-ignore` | 4 | `test-sync-two-way`, `test-sync-one-way` |
| `daemonized-list`, `kill-daemonized` | 4 | `test-background` |
| `kill-all-daemonized` | 4 | - |
| `port-forwarding` | 5 | `test-port-forwarding` |
| `restart`, `stop`, `terminate` | 7 | `test-restart`, `test-stop`, `test-terminate` |

`codio-tools help` shows all commands. `codio-vm` is the old name of the same tool.

## Run the checks from the terminal

One check: `bash checks/exec.sh`. All checks that leave the VM running:

```
for c in vm-info exec upload-download sync-two-way sync-one-way background port-forwarding open-app; do
  bash checks/$c.sh > /tmp/$c.txt 2>&1 && echo "PASS $c" || { echo "FAIL $c"; cat /tmp/$c.txt; }
done
```
