#!/bin/bash

while true; do
    echo "\nDirectory Management Script"
    echo "1. Create a Directory"
    echo "2. List Directories"
    echo "3. Delete a Directory"
    echo "4. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1)
            read -p "Enter the directory name to create: " dir_name
            if [ -d "$dir_name" ]; then
                echo "Directory '$dir_name' already exists."
            else
                mkdir "$dir_name" && echo "Directory '$dir_name' created successfully."
            fi
            ;;
        2)
            echo "Listing directories:"
            ls -d */ 2>/dev/null || echo "No directories found."
            ;;
        3)
            read -p "Enter the directory name to delete: " dir_name
            if [ -d "$dir_name" ]; then
                rmdir "$dir_name" 2>/dev/null && echo "Directory '$dir_name' deleted successfully." || echo "Failed to delete '$dir_name'. Make sure it is empty."
            else
                echo "Directory '$dir_name' does not exist."
            fi
            ;;
        4)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please enter a number between 1 and 4."
            ;;
    esac
done

