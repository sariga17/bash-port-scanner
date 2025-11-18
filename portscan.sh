#!/bin/bash

echo "Enter target IP:"
read target

echo "Enter starting port:"
read start_port

echo "Enter ending port:"
read end_port

echo "Scanning $target from port $start_port to $end_port ..."

for ((port=start_port; port<=end_port; port++)); do
    if timeout 1 bash -c "echo >/dev/tcp/$target/$port" 2>/dev/null; then
        echo "Port $port is OPEN"
    else
        echo "Port $port is CLOSED"
    fi
done

echo "Scan complete!"
