#!/bin/bash

# Create a sample input file
echo "Hello, this is a test file for input redirection." > input.txt
echo "This file contains sample text data for testing." >> input.txt
echo "End of input file." >> input.txt

# Output and error files
output_file="output.txt"
error_file="error_log.txt"

# Clear previous output files
> "$output_file"
> "$error_file"

# Input Redirection (<)
echo "Reading input from input.txt using input redirection:"
while read line; do
    echo "Read line: $line"
done < input.txt

# Output Redirection (>)
echo "This is a test output" > "$output_file"
echo "Data written to output.txt using > (overwrite mode)."

# Output Append (>>)
echo "Appending this line to output file." >> "$output_file"
echo "Data appended to output.txt using >> (append mode)."

# Error Redirection (2>)
ls non_existing_file 2> "$error_file"
echo "Error message redirected to error_log.txt using 2>."

# Error Append (2>>)
ls another_missing_file 2>> "$error_file"
echo "Appending error message to error_log.txt using 2>>."

# Pipe (|)
echo "Using a pipe to filter specific text from input.txt:"
cat input.txt | grep "test"

# Combined Redirection (Output + Error)
echo "Writing output and error to a single file."
(ls -l && ls nonexistent_file) > combined_output.txt 2>&1

echo "All operations completed. Check output.txt, error_log.txt, and combined_output.txt."

