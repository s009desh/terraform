module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.6.1"

  name = "practice"
  cidr = var.cidr

  azs = var.availability_zones

  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  create_database_subnet_group       = true
  create_database_subnet_route_table = true
  enable_dns_hostnames               = true
  enable_dns_support                 = true

  public_subnet_tags = {
    type                                              = "public subnet"
    "kubernetes.io/role/elb"                          = 1
    "kubernetes.io/cluster/${local.eks_cluster_name}" = "shared"
  }

  private_subnet_tags = {
    type                                              = "private subnet"
    "kubernetes.io/role/internal-elb"                 = 1
    "kubernetes.io/cluster/${local.eks_cluster_name}" = "shared"
  }


  database_subnets = var.database_subnets

  enable_nat_gateway = true
  single_nat_gateway = true

  map_public_ip_on_launch = true

  vpc_tags = local.comman_tag

  database_subnet_tags = {
    Name = "sourabh-database-subnet"
  }

}