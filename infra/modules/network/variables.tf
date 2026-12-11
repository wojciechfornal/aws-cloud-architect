variable "name" {

  description = "Prefix used for naming supporting network resources (route tables, IGW, endpoints etc.)"
  type        = string

}

variable "vpc_name" {

  description = "Explicit custom name tag"
  type        = string

}

variable "vpc_cidr" {

  description = "IPv4 CIDR block for VPC"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block"
  }

}

variable "public_subnets" {

  description = "Map of public subnets"
  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))

}

variable "private_subnets" {

  description = "Map of private subnets"

  type = map(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))

}

variable "igw_name" {

  description = "Internet Gateway name"
  type        = string

}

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

  // TODO: Validation - CIDR
  // TODO: Validation - only IGW allowed

}

variable "private_routes" {

  description = "Map of custom routes to add to the private route table"

  type = map(object({
    destination_cidr_block = string
    target                 = string
  }))

  default = {}

  // TODO: Validation - CIDR
  // TODO: Validation - targets must be "vgw"
  // TODO: Validation - VPN must be enabled when there are "vgw" routes

}

// ----------------------------------------------------------------------
// VPN
// ----------------------------------------------------------------------

variable "enable_vpn" {
  description = "Whether to provision Site-to-Site VPN resources (incurs hourly AWS charges when true)."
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

variable "hq_bgp_asn" {
  description = "BGP ASN of the corporate HQ VPN device."
  type        = number
  default     = 65000
}

variable "vpn_static_routes_only" {
  description = "Use static routing instead of BGP for the Site-to-Site VPN."
  type        = bool
  default     = true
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