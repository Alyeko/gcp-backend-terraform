# GCP backend infrastructure

This repository has two independent Terraform root modules:

- `terraform/bootstrap`: creates the GCS bucket that stores the infrastructure
  Terraform state. Its own state is local during bootstrap; preserve that state
  file securely and do not commit it.
- `terraform/infrastructure`: provisions the application resources and stores
  its state remotely in the bucket created by bootstrap.

See `terraform/bootstrap/README.md` and
`terraform/infrastructure/README.md` for the execution sequence.
