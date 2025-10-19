resource "google_gke_hub_membership" "membership" {
  membership_id = "mrscrapper-membership"
  location = "global"
  endpoint {
    gke_cluster {
      resource_link = "//container.googleapis.com/${google_container_cluster.gke.id}"
    }
  }

  depends_on = [ google_container_cluster.gke, google_project_service.api ]
}

resource "google_gke_hub_feature" "service_mesh" {
  name = "servicemesh"
  location = "global"

  depends_on = [ google_project_service.api ]
}

resource "google_gke_hub_feature_membership" "feature_member" {
  location = "global"
  feature = google_gke_hub_feature.service_mesh.name
  membership = google_gke_hub_membership.membership.membership_id
  mesh {
    management = "MANAGEMENT_AUTOMATIC"
  }
}