#!/bin/bash

# Function to demonstrate process control commands
process_control_demo() {
    # Start a simple background task (sleep for 60 seconds)
    echo "Starting a background task..."
    sleep 60 &  # Start a background task
    bg_pid=$!  # Capture the process ID of the background task
    echo "Background task started with PID: $bg_pid"

    # List the jobs
    echo "Current jobs:"
    jobs

    # Send the background task to the foreground (fg)
    echo "Bringing the background task to the foreground..."
    fg %1  # Bringing the first background job to the foreground

    # After the task finishes, list the jobs again
    echo "Jobs after task completion:"
    jobs

    # Demonstrating the kill command to terminate the background task if still running
    if kill -0 "$bg_pid" 2>/dev/null; then
        echo "Killing the background task with PID: $bg_pid"
        kill "$bg_pid"
    else
        echo "Background task is already completed."
    fi

    # Final job status
    echo "Final job status:"
    jobs
}

# Execute the process control demonstration
process_control_demo

