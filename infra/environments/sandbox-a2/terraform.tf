terraform {

  required_version = ">= 1.10.0"

  required_providers {

    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

  }

  backend "s3" {

    bucket       = "wojciechfornal-aws-cloud-architect-319c2e5a51c7"
    key          = "aws-cloud-architect/sandbox-a1/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }

}