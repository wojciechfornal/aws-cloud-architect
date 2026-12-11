module "network" {

  source = "../../modules/network"

  name                     = "${var.project_name}-${var.environment}"
  vpc_name                 = var.vpc_name
  vpc_cidr                 = var.vpc_cidr
  igw_name                 = var.igw_name
  public_subnets           = var.public_subnets
  private_subnets          = var.private_subnets
  public_route_table_name  = var.public_route_table_name
  private_route_table_name = var.private_route_table_name
  public_routes            = var.public_routes
  private_routes           = var.private_routes
  enable_vpn               = var.enable_vpn
  vgw_name                 = var.vgw_name
  hq_vpn_ip                = var.hq_vpn_ip
  hq_cidrs                 = var.hq_cidrs
  vpc_s3_endpoint_name     = var.vpc_s3_endpoint_name

}