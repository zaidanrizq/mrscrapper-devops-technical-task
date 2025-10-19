#!/bin/bash

set -e
set -o pipefail

# Config
NAMESPACE="keda"

# Add KEDA repo to helm
echo "Adding KEDA repo to helm..."
helm repo add kedacore https://kedacore.github.io/charts  
helm repo update

# Create KEDA namespace
echo -e "\nCreting KEDA namespace..."
kubectl create namespace $NAMESPACE
kubectl label namespace $NAMESPACE istio-injection=enabled

# Install KEDA using helm"
echo -e "\nInstalling KEDA..."
helm install keda kedacore/keda --namespace $NAMESPACE
helm install http-add-on kedacore/keda-add-ons-http \
  -f keda-http-values.yaml \
  --namespace $NAMESPACE

# Wait for the deployment ready
echo -e "\nPreparing KEDA..."
sleep 30

# Expose KEDA Add Ons HTTP Interceptor Proxy Service using LoadBalancer
echo -e "\nExposing keda-add-ons-http-interceptor-proxy to use Load Balancer"
kubectl patch svc keda-add-ons-http-interceptor-proxy -n keda \
  -p '{"spec": {"type": "LoadBalancer", "ports": [{"name": "proxy", "port": 80, "targetPort": "proxy"}]}}' \
  --type merge