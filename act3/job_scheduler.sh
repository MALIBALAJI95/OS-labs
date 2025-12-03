#!/bin/bash

# Check if the user provided a file with commands and a delay
echo "Enter the file containing the list of commands:"
read command_file
echo "Enter the delay in seconds between each command execution:"
read delay

# Check if file exists
if [[ ! -f "$command_file" ]]; then
    echo "Error: File '$command_file' not found!"
    exit 1
fi

# Read and execute each command with delay
while IFS= read -r command; do
    # Remove any carriage return characters (just in case)
    command=$(echo "$command" | tr -d '\r')
    
    echo "Executing: $command"
    
    # Execute the command
    eval "$command"
    
    # Wait for the specified delay
    sleep "$delay"
done < "$command_file"

echo "All commands exectued successfully"
echo "All commands executed successfully."

