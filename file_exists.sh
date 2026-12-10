#!/bin/bash

p="$1"

if [ -f $p ]; then
    echo "file exists"
else
    echo "file not found"
fi