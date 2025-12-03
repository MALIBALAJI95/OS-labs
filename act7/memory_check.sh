#!/bin/bash

# Function to display memory usage
display_memory_usage() {
    echo "Memory Usage Report:"
    echo "---------------------"
    free -h | awk 'NR==1 || NR==2'
    echo "---------------------"
}

# Function to display top memory-consuming processes
display_top_processes() {
    echo "Top 5 Memory Consuming Processes:"
    echo "----------------------------------"
    ps -eo pid,comm,%mem --sort=-%mem | head -6
    echo "----------------------------------"
}

# Execute functions
display_memory_usage
display_top_processes
