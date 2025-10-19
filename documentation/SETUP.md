## Setup Guide

### 1. Clone the Repository:

```console
$ git clone https://github.com/zaidanrizq/mrscrapper-devops-technical-task.git
```

```console
$ cd mrscrapper-devops-technical-task
```

### 2. Login to Google Cloud using Google Cloud CLI:

```console
$ ./auth-google-cloud.sh
```

### 3. GCP Infrastructure

From the repo root directory, change directory to [terraform](terraform/):

```console
cd terraform/
```

#### 3.1. Initialize the Terraform:

```console
$ terraform init
```

#### 3.2. Adjust locals.tf variables and project billing account value:

[locals.tf](terraform/locals.tf):
```python
locals {
  project_id = "" # Adjust This
  region = "" # Adjust This
  apis = [
    "compute.googleapis.com",
    "container.googleapis.com",
    "logging.googleapis.com",
    "artifactregistry.googleapis.com",
    "mesh.googleapis.com"
  ]
}
```

[project.tf](terraform/project.tf):
```python
resource "google_project" "project" {
  name       = "MrScrapper DevOps Tech Task"
  project_id = local.project_id

  billing_account = ""  # Adjust This
  deletion_policy = "DELETE"
}
```

#### 3.3. Plan the changes:
```console
$ terraform plan
```

#### 3.4. Apply the changes:
```console
$ terraform apply
```

### 4. Build Docker Image and Push to Artifact Registry

From the repo root directory, change directory to [build-push-artifact](build-push-artifact/):

```console
cd build-push-artifact/
```

#### 4.1. Add your user to the Docker Security Group (If you already done that skip this process):

This process is required refer to this documentation: https://cloud.google.com/artifact-registry/docs/docker/authentication

```console
$ ./docker-access-mod.sh
```

#### 4.2. Adjust the variables value at [build-push-image.sh](build-push-artifact/build-push-image.sh):
```bash
#!/bin/bash

set -e
set -o pipefail

# config
PROJECT_ID="" # Adjust This
REGION="" # Adjust This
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
```

#### 4.3. Run the [build-push-image.sh](build-push-artifact/build-push-image.sh) script:

```console
$ ./build-push-image.sh
```

### 5. Connect Kubectl to the GKE Cluster using Google Cloud CLI

#### 5.1. Install GKE Google Cloud Auth Plugin

Before you begin, check whether the needed plugin is already installed:

```console
$ gke-gcloud-auth-plugin --version
```

If the output displays version information, skip this section.

Install the gke-gcloud-auth-plugin binary:

```console
$   gcloud components install gke-gcloud-auth-plugin
```

#### 5.2. Connect Kubectl to GKE Cluster

Adjust the CLUSTER_NAME, REGION, and PROJECT_ID accordingly:

```console
$ gcloud container clusters get-credentials CLUSTER_NAME --region REGION --project PROJECT_ID
```

### 6. Run MySQL in the cluster

From the repo root directory, change directory to [k8s-deployments/mysql/](k8s-deployments/mysql/):

```console
cd k8s-deployments/mysql/
```

#### 6.1. Deploy MySQL to the cluster
Adjust the NAMESPACE at [mysql-installation.sh](k8s-deployments/mysql/mysql-installation.sh) and custom values at [mysql-values.yaml](k8s-deployments/mysql/mysql-values.yaml), then run the bash script:
```console
$ ./mysql-installation.sh
```

### 7. Run To-Do App in the cluster

From the repo root directory, change directory to [k8s-deployments/todo-app](k8s-deployments/todo-app/):

```console
cd k8s-deployments/todo-app/
```

#### 7.1. Deploy To-Do App to the cluster

```console
$ kubectl apply -f ./
```

Notice the service is not exposed using LoadBalancer service type, it is because we're going to use the KEDA Add Ons HTTP Interceptor Proxy service to access the To-Do App below.

### 8. Enable Horizontal Pod Autoscaling (HPA)

From the repo root directory, change directory to [k8s-deployments/keda-hpa](k8s-deployments/keda-hpa/):

```console
cd k8s-deployments/keda-hpa/
```

#### 8.1. Install KEDA and KEDA Add Ons HTTP to the Cluster:

```console
$ ./install-keda.sh
```

Notice at the bash script file it ran:

```bash
# Expose KEDA Add Ons HTTP Interceptor Proxy Service using LoadBalancer
echo -e "\nExposing keda-add-ons-http-interceptor-proxy to use Load Balancer"
kubectl patch svc keda-add-ons-http-interceptor-proxy -n keda \
  -p '{"spec": {"type": "LoadBalancer", "ports": [{"name": "proxy", "port": 80, "targetPort": "proxy"}]}}' \
  --type merge
```

We did it because, in order KEDA can detect the request traffic going to the Scale Target Reference (Deployment), the traffic need to pass through the KEDA Add Ons HTTP Interceptor proxy service. There are many way to do it for example, using Ingress or Gateway API then route it to the keda-add-ons-http-interceptor-proxy service see the documentation: https://kedacore.github.io/http-add-on/walkthrough.html

For our purpose exposing the keda-add-ons-http-interceptor-proxy service by changing the service type to LoadBalancer is enough, where we will get the external IP Address given from the Google Cloud Load Balancing service.

#### 8.2. Deploying the HTTPScaledObject:

After getting the external ip address, you can check by running this command:

```console
$ kubectl get svc keda-add-ons-http-interceptor-proxy -n keda
```

Output:

```console
NAME                                  TYPE           CLUSTER-IP     EXTERNAL-IP     PORT(S)        AGE
keda-add-ons-http-interceptor-proxy   LoadBalancer   172.20.0.172   34.128.88.225   80:31955/TCP   7h26m
```

Copy the EXTERNAL-IP value then use this as host in [http-scaled-object.yaml](k8s-deployments/keda-hpa/http-scaled-object.yaml):

```yaml
kind: HTTPScaledObject
apiVersion: http.keda.sh/v1alpha1
metadata:
    name: todo-app-http-scaled-object
    namespace: todo-app-system
    annotations:
      httpscaledobject.keda.sh/skip-scaledobject-creation: "true"
spec:
    hosts:
        - x.x.x.x # Paste the external ip here
    pathPrefixes:
        - /
    scaleTargetRef:
        name: todo-app
        kind: Deployment
        apiVersion: apps/v1
        service: todo-app
        port: 3000
    replicas:
        min: 2
        max: 5
    scaledownPeriod: 30
    scalingMetric:
        requestRate:
            granularity: 1s
            targetValue: 50 # Task Requirement 50 Request each pod
            window: 1m
```

Apply the [http-scaled-object.yaml](k8s-deployments/keda-hpa/http-scaled-object.yaml) file:

```console
$ kubectl apply -f http-scaled-object.yaml
```

#### 8.3. Deploying the ScaledObject:

Now using this [scaled-object.yaml](k8s-deployments/keda-hpa/scaled-object.yaml) manifest file, we create HPA based on 2 trigger metric, which are if the HTTP Request each pod is above 50 and if the CPU Usage is above 70%

```console
kubectl apply -f scaled-object.yaml
```