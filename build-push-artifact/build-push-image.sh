#!/bin/bash

set -e
set -o pipefail

# config
PROJECT_ID="mrscrapper-devops-tech-task"
REGION="asia-southeast2"
REPOSITORY="todo-app-repo"
IMAGE="todo-app"
TAG="1.0"
SOURCE_DIR="../todo-app/"

# Build Image
echo "Building Docker Image..."
docker build -t "$REGION-docker.pkg.dev/$PROJECT_ID/$REPOSITORY/$IMAGE:$TAG" $SOURCE_DIR

# Authenticate to Repo
echo -e "\nAuthenticating docker to repository..."
gcloud auth configure-docker $REGION-docker.pkg.dev

# Push Image to Artifact Registry
echo -e "\nPushing image to artifact registry..."
docker push $REGION-docker.pkg.dev/$PROJECT_ID/$REPOSITORY/$IMAGE:$TAG


