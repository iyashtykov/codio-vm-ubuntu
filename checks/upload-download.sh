#!/bin/bash
# Copy a file and a folder to the VM and back, then compare.
source checks/lib.sh

SRC=$(mktemp -d)
BACK=$(mktemp -d)
mkdir "$SRC/subfolder"
echo "file $RANDOM" > "$SRC/file.txt"
head -c 5000000 /dev/urandom > "$SRC/subfolder/5mb.bin"

# One file
run codio-tools upload "$SRC/file.txt" "$VM_DIR/file.txt"
run codio-tools download "$VM_DIR/file.txt" "$BACK/file.txt"
cmp "$SRC/file.txt" "$BACK/file.txt" || fail "the file has changed"
echo "  OK: the file is the same"

# A folder with a subfolder
run codio-tools upload "$SRC" "$VM_DIR/uploaded"
run codio-tools download "$VM_DIR/uploaded" "$BACK/folder"
diff -r "$SRC" "$BACK/folder" || fail "the folder has changed"
echo "  OK: the folder is the same"

rm -r "$SRC" "$BACK"
