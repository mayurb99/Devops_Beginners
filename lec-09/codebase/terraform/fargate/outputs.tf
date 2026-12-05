output "cluster_name" {
  value = aws_ecs_cluster.this.name
}

output "task_definition" {
  description = "Family:revision of the recipe"
  value       = aws_ecs_task_definition.notes.arn
}

output "service_name" {
  value = aws_ecs_service.notes.name
}

output "class_rule" {
  value = "PLAN ONLY. After apply you would curl the task public IP :8080/health like lecture 6."
}
