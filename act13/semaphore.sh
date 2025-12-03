#!/bin/bash

SEMAPHORE=/tmp/semaphore.lock

# Function to acquire semaphore
acquire_semaphore() {
    while true; do
        if ln -s "$$" "$SEMAPHORE" 2>/dev/null; then
            echo "Semaphore acquired by process $$"
            break
        else
            echo "Waiting for semaphore..."
            sleep 1
        fi
    done
}

# Function to release semaphore
release_semaphore() {
    if [ -L "$SEMAPHORE" ] && [ "$(readlink $SEMAPHORE)" == "$$" ]; then
        rm -f "$SEMAPHORE"
        echo "Semaphore released by process $$"
    fi
}

# Critical Section
critical_section() {
    echo "Process $$ is executing critical section"
    sleep 2  # Simulating critical operation
    echo "Process $$ has finished executing critical section"
}

# Main Execution
acquire_semaphore
critical_section
release_semaphore

