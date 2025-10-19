# MrScrapper DevOps Technical Task

This repository is created to fullfill MrScrapper recruitment process as DevOps Engineer.

## Scope of Work

Here are some tech stacks i used to achive the goals of the task:

- **Operating System**: Ubuntu Desktop 24
- **Cloud Platform**: Google Cloud Platform (GCP)
- **Kubernetes Distro**: Google Kubernetes Engine (GKE)
- **Logging & Monitoring Tool**: Google Cloud Monitoring & Logging 
- **IaC Tool**: Terraform

## Prerequisites

The live demo video won't show the installation or initialization process for the prerequisites applications that are needed for the task. The prerequisites are:

- **Docker**
- **Google Cloud Account**
- **Google Cloud CLI**
- **Helm**
- **HEY**
- **Kubectl**
- **Terraform**

## Directories & Files Overview

```
.
├── auth-google-cloud.sh
├── build-push-artifact
│   ├── build-push-image.sh
│   └── docker-access-mod.sh
├── k8s-deployments
│   ├── keda-hpa
│   │   ├── http-scaled-object.yaml
│   │   ├── install-keda.sh
│   │   ├── keda-http-values.yaml
│   │   └── scaled-object.yaml
│   ├── mysql
│   │   ├── mysql-installation.sh
│   │   └── mysql-values.yaml
│   └── todo-app
│       ├── configmap.yaml
│       ├── deployment.yaml
│       └── service.yaml
├── scaling-test
│   ├── cpu-test.yaml
│   └── request-test.sh
├── terraform
│   ├── apis.tf
│   ├── artifact-registry.tf
│   ├── firewalls.tf
│   ├── fleet-service-mesh.tf
│   ├── gke-nodes.tf
│   ├── gke.tf
│   ├── locals.tf
│   ├── network.tf
│   ├── project.tf
│   ├── providers.tf
│   ├── terraform.tfstate
│   └── terraform.tfstate.backup
└── todo-app
    ├── Dockerfile
    ├── package.json
    ├── spec
    ├── src
    └── yarn.lock
```

### File: [**auth-google-cloud.sh**](auth-google-cloud.sh)

Used to authenticate Google Cloud CLI to the Google Cloud

### Directory: [**terraform**](terraform/)

Consist of terraform files:
1. [locals.tf](terraform/locals.tf): Defining reusable variables like project_id, region, and apis
2. [providers.tf](terraform/providers.tf): Declare Google Cloud plugins
3. [project.tf](terraform/project.tf): Google Cloud Project creation
4. [apis.tf](terraform/apis.tf): Enabling APIs defined in [locals.tf](terraform/locals.tf)
5. [network.tf](terraform/network.tf): VPC, Sub Network, NAT, Routing creation
6. [firewalls.tf](terraform/firewalls.tf): Firewall Rule creation
7. [artifact-registry.tf](terraform/artifact-registry.tf): Artifact Registry Repo creation
8. [gke.tf](terraform/gke.tf): Google Kubernetes Engine (GKE) Cluster creation
9. [gke-nodes.tf](terraform/gke-nodes.tf): GKE Node Pools creation
10. [fleet-service-mesh.tf](terraform/fleet-service-mesh.tf): Fleet Server and Service Mesh creation

### Directory: [**todo-app**](todo-app/)

The sample web app going to be deployed. It's a simple To-Do app created using Node.JS. Consist of [Dockerfile](todo-app/Dockerfile) that are required to containerize the application.

### Directory: [**build-push-artifact**](build-push-artifact/)

Consist of bash script files:
1. [docker-access-mod.sh](build-push-artifact/docker-access-mod.sh): Script to add user to the Docker Security Group
2. [build-push-image.sh](build-push-artifact/build-push-image.sh): Script to build Docker Image and Push to Artifact Registry Repo

### Directory: [**k8s-deployments**](k8s-deployments/)

Consist of manifest and bash script files to deploy needed apps. Those apps are:
1. [MySQL](k8s-deployments/mysql/): Directory consist of bash script and manifest file for installing Bitnami Replication Architectured MySQL
    1. [mysql-values.yaml](k8s-deployments/mysql/mysql-values.yaml): Custom values for installing MySQL using helm
    2. [mysql-installation.sh](k8s-deployments/mysql/mysql-installation.sh): Script to create and label Namespace, create MySQL secrets, and install MySQL using helm
2. [To-Do App](k8s-deployments/todo-app/): Directory consist of manifest files to deploy To-Do App
    1. [configmap.yaml](k8s-deployments/todo-app/configmap.yaml): Store MySQL Environment
    2. [deployment.yaml](k8s-deployments/todo-app/deployment.yaml): Deployment for To-Do App
    3. [service.yaml](k8s-deployments/todo-app/service.yaml): Expose To-Do App Deployment
3. [KEDA](k8s-deployments/keda-hpa/): Directory consist of bash script and manifest files to install KEDA and apply ScaledObject for Horizontal Pod Autoscaling
    1. [keda-http-values.yaml](k8s-deployments/keda-hpa/keda-http-values.yaml): Custom values to install KEDA HTTP Add On
    2. [install-keda.sh](k8s-deployments/keda-hpa/install-keda.sh): Script to create and label Namespace, Install KEDA, and expose KEDA Add Ons HTTP Interceptor Proxy service
    3. [http-scaled-object.yaml](k8s-deployments/keda-hpa/http-scaled-object.yaml): HTTP Scaled Object
    4. [scaled-object.yaml](k8s-deployments/keda-hpa/scaled-object.yaml): Combined Request and CPU trigger metrics for HPA using KEDA.

### Directory: [**scaling-test**](scaling-test/):

Consist of manifest file for testing HPA trigger CPU Metric and bash script file for testing HPA trigger http request:

1. [request-test.sh](scaling-test/request-test.sh): Bash script run command HEY to test HTTP Request trigger scaling
2. [cpu-test.yaml](scaling-test/cpu-test.yaml): Manifest file to run Deployment to test CPU Usage trigger scaling

## Setup & Installation Process

[See Detailed Setup Guide](documentation/SETUP.md)

## Implement Monitoring on Google Cloud

[See Monitoring and Alerting Guide](documentation/MONITORING.md)

## Centralized Logging

[See Centralized Logging Guide](documentation/LOGGING.md)