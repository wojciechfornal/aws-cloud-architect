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
  default     = "sandbox-a1"
}

variable "aws_region" {
  description = "AWS region (where VPC will be placed)"
  type        = string
}

variable "aws_account_id" {
  description = "Expected AWS account ID for this environment"
  type        = string
}

// ----------------------------------------------------------------------
// VPC
// ----------------------------------------------------------------------

variable "vpc_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

// ----------------------------------------------------------------------
// IGW
// ----------------------------------------------------------------------

variable "igw_name" {
  description = "Internet Gateway name"
  type        = string
}

// ----------------------------------------------------------------------
// Public Subnets
// ----------------------------------------------------------------------

variable "public_subnets" {
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
}

// ----------------------------------------------------------------------
// Private Subnets
// ----------------------------------------------------------------------

variable "private_subnets" {
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
}

// ----------------------------------------------------------------------
// Route Tables
// ----------------------------------------------------------------------

variable "public_route_table_name" {
  description = "Public route table name"
  type        = string
}

variable "private_route_table_name" {
  description = "Private route table name"
  type        = string
}

// ----------------------------------------------------------------------
// Routes
// ----------------------------------------------------------------------

variable "public_routes" {

  description = "Map of custom routes to add to the public route table"

  type = map(object({
    destination_cidr_block = string
    target                 = string
  }))

  default = {}

}

variable "private_routes" {

  description = "Map of custom routes to add to the private route table"

  type = map(object({
    destination_cidr_block = string
    target                 = string
  }))

  default = {}

}

// ----------------------------------------------------------------------
// VPN
// ----------------------------------------------------------------------

variable "enable_vpn" {
  description = "Whether to provision Site-to-Site VPN resources."
  type        = bool
  default     = false
}

variable "vgw_name" {
  description = "Virtual Private Gateway name"
  type        = string
}

variable "hq_vpn_ip" {
  description = "Public IPv4 address of the corporate HQ VPN device (Customer Gateway)."
  type        = string
  default     = null
}

variable "hq_cidrs" {
  description = "Corporate HQ CIDR blocks to route over the VPN when static_routes_only is true."
  type        = list(string)
  default     = []
}

// ----------------------------------------------------------------------
// VPC Endpoints
// ----------------------------------------------------------------------

variable "vpc_s3_endpoint_name" {
  description = "Name of the VPC S3 Endpoint"
  type        = string
}