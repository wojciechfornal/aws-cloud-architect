# AWS Account Setup

Each of my AWS accounts has Github added as an OIDC Identity Provider.

There is also a dedicated IAM Role for Terraform that defines what Terraform is allowed to modify in AWS and which GitHub repository/environment is allowed to assume it. Trust relationships and permissions are quite "relaxed" for non-prod accounts for now.