output "cluster_name" {
  value = aws_eks_cluster.this.name
}

output "node_groups" {
  value = [for ng in aws_eks_node_group.nodes : ng.node_group_name]
}
