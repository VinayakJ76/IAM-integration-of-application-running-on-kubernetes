module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "zero-trust"
  cluster_version = "1.29"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  eks_managed_node_groups = {
    default = {
      instance_types = ["m5.large"]
      min_size       = 2
      max_size       = 4
    }
  }
}