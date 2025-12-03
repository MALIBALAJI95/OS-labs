#!/bin/bash

echo "Parent Process ID: $$"

# Creating first child process
(
    echo "Child 1 Process ID: $$, Parent Process ID: $PPID"
    sleep 5
) &

# Creating second child process
(
    echo "Child 2 Process ID: $$, Parent Process ID: $PPID"
    sleep 5
) &

# Display the process tree
sleep 1  # Wait to ensure child processes start
echo -e "\nProcess Tree:"
ps -o pid,ppid,cmd --forest | grep -E "bash|sleep" | grep -v "grep"
