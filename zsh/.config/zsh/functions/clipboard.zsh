# Pipe stdin to clipboard
# Usage: <command> | copy
copy() {
    wl-copy
}

# Paste from clipboard to stdout
# Usage: clippaste > file  (not `paste`: that would shadow coreutils paste)
clippaste() {
    wl-paste
}
