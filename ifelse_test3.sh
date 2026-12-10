#!/bin/bash

param_number=$#
if [ "$param_number" -gt 1 ]; then
    echo "Error: too many arguments" >&2
    exit 1
fi

score=$1
if [ -z "$score" ]; then
    echo "Usage: ./ifelse_test3.sh <score>" >&2
    exit 1
fi

if [ "$score" -ge 90 ]; then
    echo "Excellent"
elif [ "$score" -ge 70 ]; then
    echo "Good"
elif [ "$score" -ge 50 ]; then
    echo "Average"
else
    echo "Fail"
fi
exit 0