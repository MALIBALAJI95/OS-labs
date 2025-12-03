#!/bin/bash

# Display message
echo "Listing all .txt files in the current directory:"

# Use command piping to list, filter, and sort files
ls -l | grep "\.txt$" | sort

# Count the number of .txt files and display the total
count=$(ls -l | grep "\.txt$" | wc -l)
echo "Total .txt files: $count"

