#!/bin/sh

writefile="$1"
writestr="$2"


if [ "$#" -ne 2 ]; then
    echo "Error: missing arguments"
    echo "Usage: $0 <writefile> <writestr>"
    exit 1
fi


dirpath=$(dirname "$writefile")

if ! mkdir -p "$dirpath" 2>/dev/null; then
    echo "Error: could not create directory path"
    exit 1
fi


if ! printf '%s\n' "$writestr" > "$writefile"; then
    echo "Error: could not write to file"
    exit 1
fi

echo "File written successfully"

