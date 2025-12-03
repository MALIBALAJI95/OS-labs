#!/bin/bash

# Step 1: Prompt the user to enter the filename
read -p "Enter the filename: " filename

# Step 2: Check if the file exists
if [ ! -e "$filename" ]; then
    echo "Error: File '$filename' does not exist."
    exit 1
fi

# Step 3: Prompt the user for new file permissions
read -p "Enter new permissions (numeric format, e.g., 755): " permissions

# Step 4: Change file permissions using chmod
chmod "$permissions" "$filename"
echo "File permissions updated successfully."

# Step 5: Ask if the user wants to change file ownership
read -p "Do you want to change the file owner? (yes/no): " change_owner

if [ "$change_owner" = "yes" ]; then
    # Step 6: Prompt the user for new owner name
    read -p "Enter the new owner: " new_owner
    # Step 7: Change file owner using chown
    chown "$new_owner" "$filename"  
    echo "Owner changed successfully."
fi

# Step 8: Display updated file permissions
echo "Updated file details:"
ls -l "$filename"

