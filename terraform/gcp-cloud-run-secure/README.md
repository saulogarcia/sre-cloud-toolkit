# GCP Secure Cloud Run Starter (Terraform)

Minimal, production-inspired Terraform configuration for deploying a **Google Cloud Run (v2)** service with:

- Dedicated **VPC & Subnet** (no default network)
- **Cloud Router + Cloud NAT** with **Dynamic Port Allocation** enabled to prevent SNAT port exhaustion under high concurrency
- **Direct VPC Egress** from Cloud Run
- Dedicated **least-privilege Service Account** (never using the default Compute Engine SA)
- Private-by-default ingress (unauthenticated access is disabled unless explicitly enabled)

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your project_id and container image

terraform init
terraform plan
terraform apply
```

> **Note:** Configure a remote GCS backend (`backend "gcs"`) before using in shared or production environments.
