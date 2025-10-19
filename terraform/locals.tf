locals {
  project_id = "mrscrapper-devops-tech-task"
  region = "asia-southeast2"
  apis = [
    "compute.googleapis.com",
    "container.googleapis.com",
    "logging.googleapis.com",
    "artifactregistry.googleapis.com",
    "mesh.googleapis.com"
  ]
}