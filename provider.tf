# Provider is configured per environment via variables in the env's terraform.tfvars.
# For multi-account usage, prefer using an assume role per environment:
#
# - Provide var.assume_role_arn (e.g., arn:aws:iam::ACCOUNT_ID:role/OrgDeployRole)
# - Or set AWS_PROFILE to a profile configured with credentials for the account
#
provider "aws" {
  region = var.aws_region

  # If an assume role is provided, Terraform will assume it.
  # Otherwise, it will use default credentials or AWS_PROFILE.
  assume_role {
    role_arn = var.assume_role_arn != "" ? var.assume_role_arn : null
  }
}