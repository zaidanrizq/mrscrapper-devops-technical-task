#!/bin/bash

set -e
set -o pipefail

# Authenticate to Google Cloud
echo "Logging in to Google Cloud..."
gcloud auth application-default login