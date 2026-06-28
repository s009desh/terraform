locals {
  owner        = var.owner
  environment  = var.environment
  name         = "${local.owner}-${local.environment}"
  cluster_name = "${local.owner}-${local.environment}"
  comman_tag = {
    owner        = local.owner
    environment  = local.environment
    name         = local.name
    cluster_name = local.cluster_name
  }
  eks_cluster_name = "${local.name}-${local.cluster_name}"

}