#!/bin/bash

set -e
set -o pipefail

# Test KEDA HPA HTTP Traffic 
echo "Requesting service..."

hey -z 30s -c 100 http://34.128.88.225/