output "vpc_id" {
  value = module.vpc.vpc_id
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "node_group_names" {
  value = [for ng in module.eks.node_groups : ng]
}
