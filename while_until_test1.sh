#!/bin/bash

[[ -z $1 ]] && echo "Usage: while_test1.sh <n>" >&2 && exit 1
[[ ! $1 =~ ^[1-9][0-9]*$ ]] && echo "n must be positive number" >&2 && exit 1

n=$1
while (( $n >= 1 )); do
    echo $n
    n=$(( $n - 1 ))
done

echo "Liftoff!"

n=$1
i=0
sum=0
until (( i > n )); do
    sum=$((sum+i))
    i=$((i+1))
done
echo $sum