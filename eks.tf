module "eks" {
  # Import Module Template
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  # Cluster info (control plane)
  name               = local.name
  kubernetes_version = "1.31"

  addons = {
    vpc-cni = {
      most-recent = true
    }
    cube-proxy = {
      most-recent = true
    }
    coredns = {
      most-recent = true
    }
  }

  # Everyone can see the cluster 
  endpoint_public_access = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  # Control plane network
  control_plane_subnet_ids = module.vpc.intra_subnets

  # EKS Managed Node Groups

  eks_managed_node_groups = {
    tws-cluster-ng = {
      instance_types = ["t2.medium"]

      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity = "SPOT"
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}
