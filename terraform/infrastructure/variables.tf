variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "region" {
  description = "Region for Artifact Registry and Cloud Run."
  type        = string
  default     = "europe-west2"
}

variable "service_name" {
  description = "Cloud Run service name."
  type        = string
  default     = "mosaic-backend"
}

variable "artifact_registry_repository" {
  description = "Artifact Registry Docker repository name."
  type        = string
  default     = "mosaic"
}

variable "container_image" {
  description = "Full Artifact Registry image URI, including tag or digest."
  type        = string
}

variable "skills_bucket_name" {
  description = "Globally unique GCS bucket name used as persistent application storage."
  type        = string
}

variable "skills_repository_url" {
  description = "HTTPS clone URL for the private skills GitHub repository."
  type        = string
}

variable "github_token_secret_id" {
  description = "Secret Manager secret ID containing a GitHub token with read access to the skills repository."
  type        = string
  default     = "SKILLS-REPO-TOKEN"
}

variable "cloud_run_min_instances" {
  description = "Minimum Cloud Run instances."
  type        = number
  default     = 0
}

variable "cloud_run_max_instances" {
  description = "Maximum Cloud Run instances."
  type        = number
  default     = 3
}

variable "cloud_run_cpu" {
  description = "Cloud Run CPU allocation."
  type        = string
  default     = "1"
}

variable "cloud_run_memory" {
  description = "Cloud Run memory allocation."
  type        = string
  default     = "512Mi"
}
