# aws-terraform-infrastructure
#
# Terraform version and provider requirements.
# Run `terraform init` before `plan` / `apply` — it downloads the
# AWS provider and creates .terraform.lock.hcl (commit that file).

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}
