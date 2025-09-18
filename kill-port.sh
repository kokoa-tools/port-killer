#!/bin/bash

# Port Killer - Kill processes using specific ports
# Usage: kill-port <port_number>

# Remove set -e to handle errors gracefully

if [ $# -eq 0 ]; then
    echo "Usage: $0 <port_number>"
    echo "Example: $0 3000"
    exit 1
fi

PORT=$1

# Validate port number
if ! [[ "$PORT" =~ ^[0-9]+$ ]] || [ "$PORT" -lt 1 ] || [ "$PORT" -gt 65535 ]; then
    echo "Error: Invalid port number. Port must be between 1 and 65535."
    exit 1
fi

# Check if lsof is available
if ! command -v lsof &> /dev/null; then
    echo "Error: lsof command not found. Please install lsof to use this script."
    exit 1
fi

# Function to check and stop Docker containers
check_docker_containers() {
    if command -v docker &> /dev/null; then
        echo "Checking for Docker containers using port $PORT..."

        # Find containers using the port
        CONTAINERS=$(docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Ports}}" | grep ":$PORT->" | awk '{print $1}' 2>/dev/null)

        if [ -n "$CONTAINERS" ]; then
            echo "Found Docker containers using port $PORT:"
            docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Ports}}" | grep ":$PORT->"

            for CONTAINER in $CONTAINERS; do
                echo "Stopping container $CONTAINER..."
                docker stop "$CONTAINER" > /dev/null 2>&1
                if [ $? -eq 0 ]; then
                    echo "✅ Container $CONTAINER stopped successfully"
                else
                    echo "⚠️  Failed to stop container $CONTAINER, trying to kill..."
                    docker kill "$CONTAINER" > /dev/null 2>&1
                    if [ $? -eq 0 ]; then
                        echo "✅ Container $CONTAINER killed successfully"
                    else
                        echo "❌ Failed to kill container $CONTAINER"
                    fi
                fi
            done
            return 0
        fi
    fi
    return 1
}

# First check for Docker containers
if check_docker_containers; then
    echo "Docker containers stopped. Checking if port is still in use..."
fi

# Check for processes using the port
PID=$(lsof -ti:$PORT 2>/dev/null)

if [ -z "$PID" ]; then
    echo "No process found using port $PORT"
    exit 0
fi

echo "Found process $PID using port $PORT"
echo "Killing process..."

kill -9 $PID

if [ $? -eq 0 ]; then
    echo "Process $PID killed successfully"
else
    echo "Failed to kill process $PID"
    exit 1
fi
