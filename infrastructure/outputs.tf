output "cloud_run_service_url" {
  description = "HTTPS URL of the deployed Cloud Run service."
  value       = google_cloud_run_v2_service.backend.uri
}

output "skills_bucket_name" {
  description = "Persistent GCS bucket mounted at /mnt/gcs in Cloud Run."
  value       = google_storage_bucket.skills.name
}

output "artifact_registry_repository" {
  description = "Artifact Registry repository resource name."
  value       = google_artifact_registry_repository.backend.name
}

output "runtime_service_account" {
  description = "Cloud Run runtime service account email."
  value       = google_service_account.cloud_run.email
}

output "github_token_secret_id" {
  description = "Secret Manager secret ID; add a secret version separately."
  value       = google_secret_manager_secret.github_token.secret_id
}
