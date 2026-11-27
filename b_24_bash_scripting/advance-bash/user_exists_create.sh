#!/usr/bin/env bash

set -euo pipefail

# Ensure the script runs with root privileges
if [[ "$EUID" -ne 0 ]]; then
  echo "Please run this script as root or with sudo."
  exit 1
fi

read -r -p "Enter username to check/create: " username

if [[ -z "$username" ]]; then
  echo "Error: Username cannot be empty."
  exit 1
fi

# Check if the user already exists
if id "$username" &>/dev/null; then
  echo "User '$username' already exists."
  read -r -p "Do you want to reset the password for '$username'? (y/n): " reset_pw
  if [[ ! "$reset_pw" =~ ^[Yy]$ ]]; then
    echo "Exiting without changes."
    exit 0
  fi
else
  echo "User '$username' not found. Creating user..."
  useradd -m -s /bin/bash "$username"
  echo "User '$username' created."
fi

# Prompt twice for the password so typos are caught
while true; do
  read -r -s -p "Enter password for '$username': " password
  echo ""
  read -r -s -p "Confirm password: " password_confirm
  echo ""

  if [[ -z "$password" ]]; then
    echo "Password cannot be empty. Try again."
  elif [[ "$password" != "$password_confirm" ]]; then
    echo "Passwords do not match. Try again."
  else
    break
  fi
done

echo "$username:$password" | chpasswd
unset password password_confirm

echo "Password set successfully for '$username'."
