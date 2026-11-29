output "terraform_state_bucket" {
  description = "Bucket name to configure as the infrastructure root's GCS backend."
  value       = google_storage_bucket.terraform_state.name
}
