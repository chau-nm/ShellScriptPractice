#!/bin/bash

read -rp "Record (name:uid:color): " line

IFS=: read -r name uid color extra <<< "$line"

if [[ -z $name || -z $uid || -z $color || -n $extra ]]; then
    echo "Error: expected name:uid:color" >&2
    exit 1
fi

errors=""

if [[ ! $name =~ ^[[:alpha:]][[:alnum:]]{2,15}$ ]]; then
    errors="${errors}- invalid name\n"
fi

if [[ ! $uid =~ ^[1-9][[:digit:]]*$ ]] || (( uid < 1000 || uid > 60000 )); then
    errors="${errors}- invalid uid\n"
fi

if [[ ! $color =~ ^#([[:xdigit:]]{3}){1,2}$ ]]; then
    errors="${errors}- invalid color\n"
fi

if [[ -n $errors ]]; then
    echo "Invalid record:" >&2
    printf '%b' "$errors" >&2
    exit 2
fi

echo "User $name (uid $uid) color ${color,,}"

entry=$(grep "^$name:" /etc/passwd)
if [[ -n $entry ]]; then
    IFS=: read -r _ _ _ _ _ home shell <<< "$entry"
    echo "Warning: $name already exists (home=$home, shell=$shell)" >&2
fi

exit 0