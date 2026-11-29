resource "google_service_account" "cloud_run" {
  project      = var.project_id
  account_id   = "mosaic-backend-runtime"
  display_name = "Mosaic backend Cloud Run runtime"
}
