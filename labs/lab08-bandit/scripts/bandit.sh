#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Error: exactly one argument (the level number) is required." >&2
    echo "Usage: $0 <level-number>" >&2
    exit 1
fi

if ! [[ $1 =~ ^[0-9]+$ ]]; then
    echo "Error: '$1' is not a number." >&2
    echo "Usage: $0 <level-number>" >&2
    exit 1
fi

ssh -p 2220 "bandit$1@bandit.labs.overthewire.org"
