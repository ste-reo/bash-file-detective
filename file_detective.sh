#!/bin/bash

set -euo pipefail

echo "================================"
echo "       FILE DETECTIVE"
echo "================================"

TARGET="${1:-}"

if [ -z "$TARGET" ]; then
    echo "Usage: ./file_detective.sh <directory>"
    exit 1
fi

if [ ! -d "$TARGET" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

echo "Investigating: $TARGET"
echo "Directory found!"

echo
echo "Scanning for empty files..."

EMPTY_FILES=$(find "$TARGET" -type f -empty)

if [ -n "$EMPTY_FILES" ]; then
    echo "$EMPTY_FILES"
else
    echo "No empty files found."
fi

echo
echo "Scanning for empty directories..."
EMPTY_DIRS=$(find "$TARGET" -type d -empty)
if [ -n "$EMPTY_DIRS" ]; then
    echo "$EMPTY_DIRS"
else
    echo "No empty directories found."
fi
