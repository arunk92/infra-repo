module "vpc" {
  source = "./modules/vpc"
}

module "eks" {
  source = "terraform-aws-modules/eks/aws"
  cluster_name = "myapp-eks-cluster"
  version = "~> 20.8"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
}

