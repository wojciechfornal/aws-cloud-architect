provider "aws" {

  region              = var.aws_region
  allowed_account_ids = [var.aws_account_id]

  default_tags {
    tags = {
      "project-name"  = var.project_name
      "project-owner" = var.project_owner
      "environment"   = var.environment
      "managed-by"    = "terraform"
    }
  }

}