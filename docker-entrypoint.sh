#!/bin/sh
set -e

echo "Starting Docker daemon..."
dockerd &

# Wait for Docker socket
while [ ! -S /var/run/docker.sock ]; do
  sleep 1
done

echo "Docker is ready, starting Jenkins..."
exec /usr/local/bin/jenkins.sh