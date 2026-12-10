#!/bin/bash

# Check root permissions
if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo"
    exit 1
fi

# Keep asking until a valid username is entered
while true
do
    read -p "Enter username: " username

    if [ -z "$username" ]; then
        echo "Username cannot be empty. Try again."

    elif ! [[ "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
        echo "Invalid username. Try again."

    elif getent passwd "$username" > /dev/null; then
        echo "User '$username' already exists!"
        echo "Please enter another username."

    else
        break
    fi
done

# Create user
if useradd -m "$username"; then
    echo "User '$username' created successfully!"
else
    echo "User creation failed."
    exit 1
fi

# Set password
passwd "$username"

# Verify user
id "$username"
