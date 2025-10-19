resource "google_artifact_registry_repository" "artifact_repo" {
  location      = local.region
  repository_id = "todo-app-repo"
  description   = "Docker repository for Todo App"
  format        = "DOCKER"

  docker_config {
    immutable_tags = true
  }

  vulnerability_scanning_config {
    enablement_config = "DISABLED"
  }

  depends_on = [ google_project_service.api ]
}