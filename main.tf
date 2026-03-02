module "vpc" {
  source = "./modules/vpc"
}

module "eks" {
  source = "./modules/eks"
#  cluster_name = "myapp-eks-cluster"
#  version = "~> 20.8"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

#  cluster_endpoint_public_access  = true
#  cluster_endpoint_private_access = true

#  enable_irsa = true

#  eks_managed_node_groups = {
#    default = {
#      instance_types = ["t3.medium"]
#      desired_size   = 1
#      min_size       = 1
#      max_size       = 2
#      }
#  }
}

