#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Usage: ifelse_test6.sh <path>" >&2
    exit 1;
fi

path=$1
if [[ -L "$path" ]]; then
    echo "$path is a symlink -> $(readlink $path)"
    if [[ ! -e $(readlink $path) ]]; then
        echo "Error: broken symlink" >&2
        exit 2
    fi
fi

if [[ ! -e "$path" ]]; then
    echo "Error: $path does not exist" >&2
    exit 2
fi

if [[ -d "$path" ]]; then
    echo "$path is a directory with $(ls -A $path | wc -l) item"
fi

if [[ -f "$path" ]]; then
    echo "$path is a regular file"
    if [[ ! -s "$path" ]]; then
        echo "(empty)"
    fi
fi

echo "Permission: "
if [[ -r "$path" ]]; then
    echo "r"
else
    echo "-"
fi

if [[ -w "$path" ]]; then
    echo "w"
else
    echo "-"
fi

if [[ -x "$path" ]]; then
    echo "x"
else
    echo "-"
fi

exit 0