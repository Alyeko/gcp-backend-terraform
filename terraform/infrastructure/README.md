# Infrastructure

This root provisions the application GCS bucket, runtime service account and
IAM, Secret Manager secret, Artifact Registry repository, and Cloud Run service.
Its Terraform state is stored remotely in the bootstrap-created bucket.

The backend image, Artifact Registry repository, and `SKILLS-REPO-TOKEN` secret
already exist. Import the repository and secret into Terraform state before
applying the infrastructure.

1. Complete bootstrap and note the state bucket name.
2. Copy `backend-config.hcl.example` to `backend-config.hcl`; this file is
   ignored by Git. Confirm its `bucket` matches the bootstrap bucket.
3. Create `terraform.tfvars` (ignored by Git) using the values below.
4. Initialize Terraform and import the existing repository and secret:

   ```bash
   terraform init -backend-config=backend-config.hcl
   terraform import google_artifact_registry_repository.backend \
     projects/cicd-github-cloudrun/locations/europe-west2/repositories/mosaic
   terraform import google_secret_manager_secret.github_token \
     projects/cicd-github-cloudrun/secrets/SKILLS-REPO-TOKEN
   ```

5. Run `terraform plan` and review the proposed changes. Then run
   `terraform apply`. This creates the skills bucket and Cloud Run service.

Example `terraform.tfvars`:

```hcl
project_id                    = "cicd-github-cloudrun"
region                        = "europe-west2"
container_image               = "europe-west2-docker.pkg.dev/cicd-github-cloudrun/mosaic/mosaic-backend:48331ee67cde053c2a868fa1696118915e7685a6"
skills_bucket_name            = "persistent-volume-bucket"
skills_repository_url         = "https://github.com/Alyeko/skills.git"
```

Commands:

```bash
cd terraform/infrastructure
cp backend-config.hcl.example backend-config.hcl
# Confirm backend-config.hcl and terraform.tfvars are populated.
terraform fmt -check -recursive ..
terraform validate
terraform plan
terraform apply
```

The existing `SKILLS-REPO-TOKEN` secret must have an active version. If it does
not, add one without putting the token in configuration, tfvars, or Git:

```bash
printf '%s' 'YOUR_GITHUB_TOKEN' | gcloud secrets versions add SKILLS-REPO-TOKEN \
  --data-file=- --project=cicd-github-cloudrun
```

Use a fine-grained GitHub token with read-only Contents permission for the
private `skills` repository. The Cloud Run runtime service account receives
Secret Manager access through Terraform.

The Terraform GitHub Actions workflow requires a Workload Identity provider
that trusts the Terraform repository. The provider configured for
`Alyeko/backend` is restricted to that repository and cannot authenticate this
workflow unless its trust condition is also updated.
