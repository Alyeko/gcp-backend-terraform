resource "google_artifact_registry_repository" "backend" {
  project       = var.project_id
  location      = var.region
  repository_id = var.artifact_registry_repository
  description   = "Docker images for the Mosaic backend"
  format        = "DOCKER"

  depends_on = [google_project_service.required]
}
