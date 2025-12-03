#!/bin/bash

# Define log files
LOG_FILE="output.log"
ERROR_FILE="error.log"

# Open file descriptors
exec 3> "$LOG_FILE"   # FD 3 for standard output
exec 4> "$ERROR_FILE"  # FD 4 for error output

# Function to log messages
log_info() {
    echo "[INFO] $1" >&3  # Log info messages to FD 3 (LOG_FILE)
}

log_error() {
    echo "[ERROR] $1" >&4  # Log error messages to FD 4 (ERROR_FILE)
}

# Start logging
log_info "Starting the script execution."

# Check if the directory exists before listing it
DIR_TO_CHECK="/nonexistent_directory"

if [ -d "$DIR_TO_CHECK" ]; then
    log_info "Listing directory: $DIR_TO_CHECK"
    ls "$DIR_TO_CHECK" >&3
else
    log_info "Directory $DIR_TO_CHECK does not exist. Skipping listing."
fi

# Create a temporary file
log_info "Attempting to create a temp file."
TEMP_FILE=$(mktemp 2>> "$ERROR_FILE") || { log_error "Failed to create temp file"; exit 1; }

# Write to the temporary file
log_info "Writing to temp file."
echo "Sample content" > "$TEMP_FILE" 2>>"$ERROR_FILE" || log_error "Failed to write to temp file"

# Display file content
log_info "Displaying file content:"
cat "$TEMP_FILE" >&3  # Redirect output to LOG_FILE

# Clean up temporary file
log_info "Cleaning up temp file."
rm -f "$TEMP_FILE" 2>>"$ERROR_FILE" || log_error "Failed to remove temp file"

# Close file descriptors
exec 3>&-
exec 4>&-

# Display log file contents
echo "========== Output Log =========="
cat "$LOG_FILE"
echo "========== Error Log =========="
cat "$ERROR_FILE"

