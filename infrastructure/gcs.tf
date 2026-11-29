resource "google_storage_bucket" "skills" {
  name                        = var.skills_bucket_name
  location                    = var.region
  project                     = var.project_id
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false

  # Object versioning protects against accidental overwrites/deletions.
  versioning {
    enabled = true
  }

  labels = {
    managed_by = "terraform"
    purpose    = "application-data"
  }

  depends_on = [google_project_service.required]
}
