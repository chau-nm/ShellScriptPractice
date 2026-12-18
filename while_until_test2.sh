#!/bin/bash

secret=${SECRET:-$(( RANDOM % 100 + 1 ))}
MAX_GUESS=7

guess_count=0
result=lose

while (( guess_count < MAX_GUESS )); do
    read -rp "Guess (1-100, q to quit): " key || { echo; echo "Bye" >&2; exit 1; }

    if [[ $key == q ]]; then
        result=quit
        break
    fi

    if [[ ! $key =~ ^[[:digit:]]+$ ]] || (( 10#$key < 1 || 10#$key > 100 )); then
        echo "Please enter a number from 1 to 100"
        continue
    fi

    (( guess_count++ ))
    key=$(( 10#$key ))

    if (( key < secret )); then
        echo "Too low"
    elif (( key > secret )); then
        echo "Too high"
    else
        result=win
        break
    fi
done

if [[ $result == win ]]; then
    echo "Correct! You got it in $guess_count tries"
    exit 0
elif [[ $result == quit ]]; then
    echo "Gave up. The number was $secret"
    exit 2
else
    echo "Out of tries. The number was $secret"
    exit 3
fi