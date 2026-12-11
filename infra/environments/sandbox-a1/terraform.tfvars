aws_region     = "us-west-1"
aws_account_id = "359598898883"

vpc_name = "TradingSystemVPC"
vpc_cidr = "172.19.0.0/16"

// ----------------------------------------------------------------------
// IGW
// ----------------------------------------------------------------------

igw_name = "TradingSystemIGW"

// ----------------------------------------------------------------------
// Public Subnets
// ----------------------------------------------------------------------

public_subnets = {

  "pub-sub-1" = {
    name              = "Public Subnet 1"
    availability_zone = "us-west-1a"
    cidr_block        = "172.19.0.0/26"
  }

  "pub-sub-2" = {
    name              = "Public Subnet 2"
    availability_zone = "us-west-1c"
    cidr_block        = "172.19.0.64/26"
  }

}

// ----------------------------------------------------------------------
// Private Subnets
// ----------------------------------------------------------------------

private_subnets = {

  "prv-sub-1" = {
    name              = "Private Subnet 1"
    availability_zone = "us-west-1a"
    cidr_block        = "172.19.4.0/22"
  }

  "prv-sub-2" = {
    name              = "Private Subnet 2"
    availability_zone = "us-west-1c"
    cidr_block        = "172.19.8.0/22"
  }

}

// ----------------------------------------------------------------------
// Route Tables
// ----------------------------------------------------------------------

public_route_table_name  = "TradingSystemPublicRouteTable"
private_route_table_name = "TradingSystemPrivateRouteTable"

enable_vpn = true
vgw_name   = "VPN to Corp HQ"
// TODO: Set once known
hq_vpn_ip = ""
hq_cidrs  = ["192.168.0.0/16"]

// ----------------------------------------------------------------------
// Routes
// ----------------------------------------------------------------------

public_routes = {

  "default-internet" = {
    destination_cidr_block = "0.0.0.0/0"
    // The "igw" will be "translated" in network module into actual IGW
    target = "igw"
  }

}

private_routes = {

  "corp-hq-vpn" = {
    destination_cidr_block = "192.168.48.0/20"
    // This "symbolic" reference will be translated to the actual VPN Gateway ID
    // @see network module's routing
    target = "vgw"
  }

}


// ----------------------------------------------------------------------
// VPC Endpoints
// ----------------------------------------------------------------------

vpc_s3_endpoint_name = "TradingSystemS3Endpoint"
