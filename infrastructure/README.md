# Infrastructure

This root provisions the application GCS bucket, runtime service account and
IAM, Secret Manager secret, Artifact Registry repository, and Cloud Run service.
Its Terraform state is stored remotely in the bootstrap-created bucket.

1. Complete bootstrap first and note the output bucket name.
2. Copy `backend-config.hcl.example` to `backend-config.hcl`; replace the bucket.
   `backend-config.hcl` is ignored by Git.
3. Create a `terraform.tfvars` file (also ignored by Git) using the example below.
4. Add a GitHub token as a Secret Manager secret version after the secret exists.
5. Apply infrastructure, then deploy an image built by the backend workflow.

Example `terraform.tfvars`:

```hcl
project_id                    = "cicd-github-cloudrun"
region                        = "europe-west2"
container_image               = "europe-west2-docker.pkg.dev/cicd-github-cloudrun/mosaic/mosaic-backend:YOUR_TAG"
skills_bucket_name            = "persistent-volume-bucket"
skills_repository_url         = "https://github.com/Alyeko/skills.git"
```

Commands:

```bash
cd terraform/infrastructure
cp backend-config.hcl.example backend-config.hcl
# Set bucket = "tfstate-2026-cicd-github-cloudrun" in backend-config.hcl
# Edit backend-config.hcl and terraform.tfvars
terraform init -backend-config=backend-config.hcl
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Add the GitHub token without putting it in Terraform configuration, tfvars, or
Git. After the first apply creates the secret:

```bash
printf '%s' 'YOUR_GITHUB_TOKEN' | gcloud secrets versions add SKILLS-REPO-TOKEN \
  --data-file=- --project=cicd-github-cloudrun
```

Use a fine-grained GitHub token with read-only Contents permission for the
private `skills` repository. The Cloud Run runtime service account receives
Secret Manager access through Terraform.

The GitHub Actions deployment identity and Workload Identity Federation
provider must be provisioned/configured separately. Configure the repository
variables documented in the root README/workflow before running CI.
