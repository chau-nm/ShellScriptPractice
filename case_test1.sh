#!/bin/bash
cat <<EOF
1. Show current date and time
2. Show current directory
3. Show logged-in users
0. Quit
EOF

read -p "Enter your choice: " choice

case "$choice" in
    1)
        echo "Current date and time: $(date)"
        ;;
    2)
        echo "Current directory: $(pwd)"
        ;;
    3)
        echo "Logged-in users:"
        who
        ;;
    0)
        echo "Quitting..."
        exit 0
        ;;
    *)
        echo "Invalid choice. Please try again." >&2
        exit 1
        ;;
esac