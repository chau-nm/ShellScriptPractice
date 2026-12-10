#!/bin/bash

if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: $0 <source_dir> [dest_dir]" >&2
    exit 1
fi

source_dir=$1
dest_dir=${2:-/tmp/backups}

if [[ ! -e $source_dir ]]; then
    echo "Error: $source_dir does not exist" >&2
    exit 2
fi

if [[ ! -d $source_dir ]]; then
    echo "Error: $source_dir is not a directory" >&2
    exit 2
fi

if [[ ! -r $source_dir || ! -x $source_dir ]]; then
    echo "Error: no permission to read $source_dir" >&2
    exit 2
fi

if [[ ! -e $dest_dir ]]; then
    if ! mkdir -p "$dest_dir"; then
        echo "Error: cannot create $dest_dir" >&2
        exit 3
    fi
fi

if [[ ! -d $dest_dir ]]; then
    echo "Error: $dest_dir is not a directory" >&2
    exit 3
fi

if [[ ! -w $dest_dir ]]; then
    echo "Error: no write permission on $dest_dir" >&2
    exit 3
fi

if [[ -z $(ls -A "$source_dir") ]]; then
    echo "Warning: $source_dir is empty, nothing to back up" >&2
    exit 0
fi

name=$(basename "$source_dir")
archive="$dest_dir/${name}_$(date +%Y%m%d_%H%M%S).tar.gz"

if [[ -e $archive ]]; then
    echo "Error: $archive already exists" >&2
    exit 4
fi

if ! tar -czf "$archive" -C "$(dirname "$source_dir")" "$name"; then
    echo "Error: failed to create $archive" >&2
    rm -f "$archive"
    exit 4
fi

size=$(du -h "$archive" | cut -f1)
echo "Backup OK: $archive ($size)"
exit 0