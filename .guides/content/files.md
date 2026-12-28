| Command | What it does |
|---|---|
| `codio-tools upload <box path> <VM path>` | Copies a file or a folder to the VM once |
| `codio-tools download <VM path> <box path>` | Copies a file or a folder from the VM once |

Example:

```
codio-tools upload /home/codio/workspace/README.md "/home/ubuntu/Desktop/codio-demo/README.md"
```

The file appears in the `codio-demo` folder on the VM desktop.

{Check It!|assessment}(test-upload-download)
