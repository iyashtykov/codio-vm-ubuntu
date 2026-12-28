This project is connected to a virtual machine (VM) with Ubuntu. There are two computers here:

| | What it is | Where you see it |
|---|---|---|
| **Box** | The Codio project: files, guide, terminal | File tree, **Terminal** tab |
| **VM** | A separate Ubuntu computer | **VM** tab |

`codio-tools` is a command in the **box**. It controls the VM from outside; it is not installed inside the VM.

Opening the **VM** tab starts the VM. The first start takes about a minute.

The terminal under the VM has run `.guides/startup.sh`. It starts folder sync and port forwarding for pages 4 and 5.

Try it in the terminal:

```
codio-tools status
codio-tools get-ip
codio-tools help
```

Or press a button: each one runs one command.

{Check It!|assessment}(test-start)

{Check It!|assessment}(test-status)

{Check It!|assessment}(test-ping)

{Check It!|assessment}(test-get-ip)

{Check It!|assessment}(test-get-host-name)

{Check It!|assessment}(test-get-project-info)

{Check It!|assessment}(test-help)

### Check everything at once

{Check It!|assessment}(test-vm-info)
