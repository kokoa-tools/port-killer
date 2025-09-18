#!/bin/bash

# Port Killer Installation Script
# This script installs kill-port as a global command

SCRIPT_NAME="kill-port"
INSTALL_DIR="/usr/local/bin"
SOURCE_SCRIPT="kill-port.sh"

# Check if script exists
if [ ! -f "$SOURCE_SCRIPT" ]; then
    echo "Error: $SOURCE_SCRIPT not found in current directory"
    exit 1
fi

# Check if running with sufficient privileges
if [ "$EUID" -ne 0 ]; then
    echo "This script requires sudo privileges to install to $INSTALL_DIR"
    echo "Please run: sudo ./install.sh"
    exit 1
fi

# Create install directory if it doesn't exist
if [ ! -d "$INSTALL_DIR" ]; then
    echo "Creating directory $INSTALL_DIR..."
    mkdir -p "$INSTALL_DIR"
fi

# Copy script to install directory
echo "Installing $SCRIPT_NAME to $INSTALL_DIR..."
cp "$SOURCE_SCRIPT" "$INSTALL_DIR/$SCRIPT_NAME"

# Make sure it's executable
chmod +x "$INSTALL_DIR/$SCRIPT_NAME"

# Verify installation
if [ -f "$INSTALL_DIR/$SCRIPT_NAME" ]; then
    echo "✅ Successfully installed $SCRIPT_NAME"
    echo "You can now use: $SCRIPT_NAME <port_number>"
    echo "Example: $SCRIPT_NAME 3000"
else
    echo "❌ Installation failed"
    exit 1
fi
