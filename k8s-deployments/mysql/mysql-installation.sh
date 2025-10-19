#!/bin/bash

set -e 
set -o pipefail

# Config
NAMESPACE="todo-app-system"

# Create namespace
echo "Creating namespace..."
kubectl create namespace $NAMESPACE
kubectl label namespace $NAMESPACE istio-injection=enabled
kubectl config set-context --current --namespace=$NAMESPACE

# Create Secret
echo -e "\nCreating MySQL Secrets..."
kubectl create secret generic mysql-secrets \
  --from-literal=mysql-root-password=$ROOT_PASSWORD \
  --from-literal=mysql-password=$USER_PASSWORD \
  --from-literal=mysql-replication-password=$REPLICATION_PASSWORD \
  --dry-run=client -o yaml | kubectl apply -f -

# Install Bitnami MySQL using Helm
echo -e "\nInstalling MySQL using Helm..."
helm install mysql \
  --namespace $NAMESPACE \
  -f mysql-values.yaml \
  oci://registry-1.docker.io/bitnamicharts/mysql
