resource "google_project" "project" {
  name       = "MrScrapper DevOps Tech Task"
  project_id = local.project_id

  billing_account = "01A5D4-CEB686-F157C5"
  deletion_policy = "DELETE"
}