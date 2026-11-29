resource "google_cloud_run_v2_service" "backend" {
  project  = var.project_id
  name     = var.service_name
  location = var.region

  deletion_protection = true
  ingress              = "INGRESS_TRAFFIC_ALL"

  template {
    service_account = google_service_account.cloud_run.email
    timeout         = "300s"

    scaling {
      min_instance_count = var.cloud_run_min_instances
      max_instance_count = var.cloud_run_max_instances
    }

    containers {
      image = var.container_image

      ports {
        container_port = 8080
      }

      resources {
        limits = {
          cpu    = var.cloud_run_cpu
          memory = var.cloud_run_memory
        }
      }

      env {
        name  = "SKILLS_REPO_URL"
        value = var.skills_repository_url
      }

      env {
        name = "GITHUB_TOKEN"
        value_source {
          secret_key_ref {
            secret  = google_secret_manager_secret.github_token.secret_id
            version = "latest"
          }
        }
      }

      env {
        name  = "SKILLS_MOUNT_PATH"
        value = "/mnt/gcs"
      }

      volume_mounts {
        name       = "skills-data"
        mount_path = "/mnt/gcs"
      }
    }

    volumes {
      name = "skills-data"
      gcs {
        bucket    = google_storage_bucket.skills.name
        read_only = false
      }
    }
  }

  depends_on = [
    google_project_service.required,
    google_storage_bucket_iam_member.skills_bucket_access,
    google_secret_manager_secret_iam_member.runtime_secret_access,
    google_artifact_registry_repository_iam_member.cloud_run_image_reader,
  ]
}
