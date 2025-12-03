#!/bin/bash

# Define source and backup directories
SOURCE_DIR="$1"
BACKUP_DIR="$2"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="backup_log.txt"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory does not exist. Exiting."
    exit 1
fi

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
fi

# Create a timestamped backup folder
DEST_DIR="$BACKUP_DIR/backup_$TIMESTAMP"
mkdir "$DEST_DIR"

# Copy files with attributes preserved
cp -a "$SOURCE_DIR"/* "$DEST_DIR"

# Log the backup operation
echo "Backup completed on $TIMESTAMP from $SOURCE_DIR to $DEST_DIR" >> "$LOG_FILE"

# Display success message
echo "Backup successful: Files copied to $DEST_DIR"

