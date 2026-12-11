#!/bin/bash

time_out() {
    echo
    echo "Error: timeout" >&2
    exit 1
}

read -t 15 -rsp "Password: " password || time_out
echo
read -t 15 -rsp "Confirm password: " confirm_password || time_out
echo

if [[ $password != "$confirm_password" ]]; then
    echo "Error: passwords do not match" >&2
    exit 2
fi

errors=""

if (( ${#password} < 8 )); then
    errors="${errors}- at least 8 characters\n"
fi

if [[ ! $password =~ [[:upper:]] ]]; then
    errors="${errors}- at least 1 uppercase letter\n"
fi

if [[ ! $password =~ [[:lower:]] ]]; then
    errors="${errors}- at least 1 lowercase letter\n"
fi

if [[ ! $password =~ [[:digit:]] ]]; then
    errors="${errors}- at least 1 digit\n"
fi

if [[ ! $password =~ [[:punct:]] ]]; then
    errors="${errors}- at least 1 special character\n"
fi

if [[ $password =~ [[:space:]] ]]; then
    errors="${errors}- must not contain spaces\n"
fi

if [[ -n $errors ]]; then
    echo "Weak password:" >&2
    printf '%b' "$errors" >&2
    exit 3
fi

read -n 1 -p "Show password? [y/n] " show
echo
if [[ $show == y ]]; then
    echo "Your password: $password"
else
    echo "Password saved."
fi
exit 0