#!/bin/bash

# 1. Identify the keyboard device path
KBD_DEV=$(sudo libinput list-devices | grep -A 5 "AT Translated Set 2 keyboard">

if [ -z "$KBD_DEV" ]; then
    echo "Internal keyboard not found."
    exit 1
fi

# 2. Check for any existing 'grab' processes
PIDS=$(pgrep -f "evtest --grab $KBD_DEV")

if [ -z "$PIDS" ]; then
    echo "Disabling Internal Keyboard ($KBD_DEV)..."
    # Run evtest in the background
    sudo evtest --grab "$KBD_DEV" > /dev/null 2>&1 &
    echo "Keyboard DISABLED."
else
    echo "Enabling Internal Keyboard..."
    # Kill all matching processes to ensure a clean reset
    echo "$PIDS" | xargs sudo kill -9
    echo "Keyboard ENABLED."
fi

