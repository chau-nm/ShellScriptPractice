#!/bin/bash

if [[ $# -ne 2 ]]; then
    echo "Usage: ifelse_test7.sh <username> <age>" >&2
    exit 1
fi

username=$1
age=$2

if [[ ! $age =~ ^[0-9]+$ ]]; then
    echo "Error: Age must be positive integer" >&2
    exit 2
fi

if [[ $username == "root" ]]; then
    echo "Error: root is not allowed" >&2
    exit 3
fi

if [[ $username == admin_* ]]; then
    echo "Role: admin"
elif [[ $username == *_test ]]; then
    echo "Role: tester"
else
    echo "Role user"
fi

if [[ $username < m* ]]; then
    echo "Group: A-L"
else
    echo "Group: M-Z"
fi

if (( $age < 18 )); then
    echo "Age group: minor"
elif (( $age >= 18 && $age <=64 )); then
    echo "Age group: adult"
else
    echo "Age group: senior"
fi

if (( $age % 10 == 0 && $age > 0 )); then
    echo "Happy milestone birth day!"
fi