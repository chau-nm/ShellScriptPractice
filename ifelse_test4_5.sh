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

if [[ ! "$score" =~ ^-?[0-9]+$ ]]; then
    echo "Error: score must be an integer" >&2
    exit 3
fi

if [[ "$score" -lt 0 || "$score" -gt 100 ]]; then
    echo "Error: score must be between 0 and 100" >&2
    exit 2
fi

if [ "$score" -ge 90 ]; then
    echo "A - Excellent"
elif [ "$score" -ge 76 ]; then
    echo "B - Good"
elif [ "$score" -ge 50 ]; then
    echo "C - Average"
else
    echo "D- Fail"
fi

if [[ "$score" -ge 85 &&  "$score" -lt 89 ]]; then
    echo "Almost A!"
fi
exit 0