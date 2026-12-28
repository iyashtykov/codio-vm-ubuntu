| Command | What it does |
|---|---|
| `codio-tools exec <command>` | Runs a command in the VM, waits and prints its output |
| `codio-tools exec-async <command>` | Starts a command and returns at once. For programs that keep running: servers, desktop apps. With `exec` such a program blocks the terminal until it is closed |

`exec` takes a program and its arguments, not a shell line. For pipes, `&&` or redirects call the shell yourself:

```
codio-tools exec bash -c "df -h | head -3"
```

**In scripts:** `exec` ends with exit code 0 even when the command fails in the VM. Check the text of the output: a failure starts with `err:`.

The script of the first check is in the tab next to **VM**.

{Check It!|assessment}(test-exec)

{Check It!|assessment}(test-open-app)
