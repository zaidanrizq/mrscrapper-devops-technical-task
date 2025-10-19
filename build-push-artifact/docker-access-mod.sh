#!/bin/bash

set -e
set -o pipefail

# Add user to Docker Security Group
echo "Adding user to Docker Security Group..."
sudo usermod -a -G docker ${USER}
newgrp docker