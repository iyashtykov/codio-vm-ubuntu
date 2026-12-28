| Command | VM disk | Next start |
|---|---|---|
| `codio-tools restart` | kept | starts at once |
| `codio-tools stop` | kept | the same VM with your files |
| `codio-tools terminate` | **deleted** | a new, clean VM |

Add `--wait` to `start`, `restart` or `stop` to wait until it is finished.

{Check It!|assessment}(test-restart)

{Check It!|assessment}(test-stop)

### When you are done

Terminate the VM: a stopped VM still costs money, because its disk is kept.

Do not open the previous pages after that: their **VM** and preview tabs start a new VM.

{Check It!|assessment}(test-terminate)
