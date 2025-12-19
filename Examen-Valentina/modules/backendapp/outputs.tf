output "backend_target_group_arn" {
  description = "ARN del Target Group del backend para el ALB"
  value       = aws_lb_target_group.backend.arn
}

output "instance_ids" {
  description = "IDs de las instancias EC2 del backend"
  value       = [for i in aws_instance.backend : i.id]
}
