// ----------------------------------------------------------------------
// Project / Account / Environment
// ----------------------------------------------------------------------

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "aws-cloud-architect"
}

variable "project_owner" {
  description = "Project owner"
  type        = string
  default     = "Wojciech Fornal"
}

variable "environment" {
  description = "Environment"
  type        = string
  default     = "sandbox-a2"
}

variable "aws_region" {
  description = "AWS region (where VPC will be placed)"
  type        = string
}

variable "aws_account_id" {
  description = "Expected AWS account ID for this environment"
  type        = string
}