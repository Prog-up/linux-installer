#!/bin/bash

# Check for root privileges
if [[ "$EUID" -ne 0 ]]; then
  echo "❌ Please run as root (use sudo)"
  exit 1
fi

# Check that a username was provided
if [[ -z "$1" ]]; then
  echo "Usage: $0 <username>"
  exit 1
fi

USERNAME="$1"

# Check if the user exists
if ! id "$USERNAME" &>/dev/null; then
  echo "❌ User '$USERNAME' does not exist."
  exit 1
fi

# Create a sudoers file for the user
SUDOERS_FILE="/etc/sudoers.d/$USERNAME"
echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > "$SUDOERS_FILE"

# Secure the permissions
chmod 0440 "$SUDOERS_FILE"

# Validate the syntax
#if visudo -cfv "$SUDOERS_FILE"; then
#  echo "✅ $USERNAME can now run sudo commands without password."
#else
#  echo "❌ Invalid sudoers file. Removing..."
#  rm -f "$SUDOERS_FILE"
#  exit 1
#fi

