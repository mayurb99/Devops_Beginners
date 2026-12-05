output "cluster_name" {
  value = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  description = "What kubectl would talk to after apply. You do not apply today."
  value       = aws_eks_cluster.this.endpoint
}

output "node_group" {
  value = aws_eks_node_group.this.node_group_name
}

output "class_rule" {
  value = "PLAN ONLY. Control plane is billed while the cluster exists. After apply you would kubectl apply lec-07/codebase/k8s/."
}
