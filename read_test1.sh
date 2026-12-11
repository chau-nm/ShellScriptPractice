#!/bin/bash

read -p "Name: " name
read -p "Age: " age

invalid_name() {
    echo "Error: name must contain only letters" >&2
    exit 1
}

invalid_age() {
    echo "Error: age must be a number" >&2
    exit 2
}

if [[ ! $name =~ ^[[:alpha:]]+$ ]]; then
    invalid_name
fi

if [[ ! $age =~ ^[[:digit:]]+$ ]]; then
    invalid_age
fi

echo  "Hello $name, you are $age years old"