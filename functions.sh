#!/bin/bash

# Log timestamp and user info
echo "Time and Date: $(date)" >> errorlog.txt
echo "User: $(whoami)" >> errorlog.txt

# Function to find the average of marks
findAverage() {
    local marks=("$@") # Read array from CLI
    local sum=0
    local count=0

    for mark in "${marks[@]}"; do
        if [[ "$mark" -ge 0 && "$mark" -le 100 ]]; then
            sum=$((sum + mark))
            count=$((count + 1))
        else
         echo "$(date +%T) $0 Invalid mark: $mark" >> errorlog.txt
        fi
    done
    echo "==================================================" >> errorlog.txt

    if [[ $count -gt 0 ]]; then
        echo "Average: $((sum / count))"
    else
        echo "No valid marks were provided"
    fi
}

# Function to validate an email address
validateaddress() {
    local email="$1"
    
    # Extract username and domain using string manipulation
    local username="${email%@*}"  # Everything before '@'
    local domain="${email#*@}"    # Everything after '@'

    # Check if domain matches "ub.ac.bw"
    if [[ "$domain" == "ub.ac.bw" && -n "$username" ]]; then
        echo "$email is a valid email address"
    else
        echo "$email is an invalid email address"
        echo "Invalid email: $email" >> errorlog.txt
	echo "==================================================" >> errorlog.txt

    fi
}

# Function to display the menu
show_menu() {
    echo "======================"
    echo "    MENU OPTIONS"
    echo "======================"
    echo "1) Validate Email"
    echo "2) Calculate Average"
    echo "Q) Quit"
    echo "======================"
}

# Main script loop
while true; do
    show_menu
    read -p "Enter your choice: " choice

    case "$choice" in
        1)
            read -p "Enter your email address: " email
            validateaddress "$email"
            ;;
        2)
            read -p "Enter marks separated by spaces: " -a marks
            findAverage "${marks[@]}"
            ;;
        q|Q)
            echo "Exiting script..."
            exit 0
            ;;
        *)
            echo "Invalid choice! Please enter 1, 2, or Q."
            ;;
    esac
done
