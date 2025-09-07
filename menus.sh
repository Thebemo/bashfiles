#!/bin/bash

while true; do
    echo "======================"
    echo "       MENU"
    echo "======================"
    echo "1) Show Date & Time"
    echo "2) List Files"
    echo "3) Show Current Directory"
    echo "Q) Quit"
    echo "======================"

    read -p "Enter your choice: " choice

    case "$choice" in
        1) echo "Current Date & Time: $(date)" ;;
        2) ls -l ;;
        3) pwd ;;
        q|Q) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid choice. Please enter 1, 2, 3, or Q." ;;
    esac

    echo ""  # Adds a blank line for better readability
done
