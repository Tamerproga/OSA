#!/bin/bash

if [ -z "$1" ]; then
    echo "Error: Missing level number."
    echo "Usage: $0 <level_number>"
    exit 1
fi

case "$1" in
    ''|*[!0-9]*)
        echo "Error: Argument must be a number."
        exit 1
        ;;
esac

echo "Connecting to bandit$1..."
ssh "bandit$1@bandit.labs.overthewire.org" -p 2220
