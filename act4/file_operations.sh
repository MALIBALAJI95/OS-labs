#!/bin/bash

# Function to create a file
create_file() {
    if [ -e "$1" ]; then
        echo "Error: File '$1' already exists."
    else
        touch "$1" && echo "File '$1' created successfully." || echo "Error: Failed to create file '$1'."
    fi
}

# Function to copy a file
copy_file() {
    if [ -e "$1" ]; then
        cp "$1" "$2" && echo "File '$1' copied to '$2' successfully." || echo "Error: Failed to copy file."
    else
        echo "Error: Source file '$1' does not exist."
    fi
}

# Function to move a file
move_file() {
    if [ -e "$1" ]; then
        mv "$1" "$2" && echo "File '$1' moved to '$2' successfully." || echo "Error: Failed to move file."
    else
        echo "Error: Source file '$1' does not exist."
    fi
}

# Function to delete a file
delete_file() {
    if [ -e "$1" ]; then
        rm "$1" && echo "File '$1' deleted successfully." || echo "Error: Failed to delete file."
    else
        echo "Error: File '$1' does not exist."
    fi
}

# Menu to select operation
echo "Select an operation:"
echo "1. Create a file"
echo "2. Copy a file"
echo "3. Move a file"
echo "4. Delete a file"
read -p "Enter your choice: " choice

case $choice in
    1)
        read -p "Enter file name to create: " filename
        create_file "$filename"
        ;;
    2)
        read -p "Enter source file name: " src
        read -p "Enter destination file name: " dest
        copy_file "$src" "$dest"
        ;;
    3)
        read -p "Enter source file name: " src
        read -p "Enter destination file name: " dest
        move_file "$src" "$dest"
        ;;
    4)
        read -p "Enter file name to delete: " filename
        delete_file "$filename"
        ;;
    *)
        echo "Invalid choice. Exiting."
        ;;
esac

