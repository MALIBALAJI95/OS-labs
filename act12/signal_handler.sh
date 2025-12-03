#!/bin/bash

# Function to handle signals
handle_signal() {
    echo -e "\nSignal received. Cleaning up before exiting..."
    exit 1
}

# Trap SIGINT (Ctrl+C) and SIGTERM signals
trap handle_signal SIGINT SIGTERM

echo "Process started. Press Ctrl+C to test signal handling."

# Infinite loop to keep the script running
while true; do
    echo "Running..."
    sleep 2
done

