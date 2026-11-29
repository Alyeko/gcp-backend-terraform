# Bootstrap

The bootstrap root creates the remote state bucket. It intentionally uses local
state initially because the bucket does not exist before the first apply.

```bash
cd terraform/bootstrap
terraform init
terraform fmt -check
terraform validate
terraform plan \
  -var="project_id=cicd-github-cloudrun" \
  -var="state_bucket_name=tfstate-2026-cicd-github-cloudrun"
terraform apply \
  -var="project_id=cicd-github-cloudrun" \
  -var="state_bucket_name=tfstate-2026-cicd-github-cloudrun"
terraform output
```

Keep `terraform.tfstate` and its backup securely outside Git. Do not delete
them: they track the state bucket itself. The infrastructure root uses the
created bucket as its separate remote state backend.
