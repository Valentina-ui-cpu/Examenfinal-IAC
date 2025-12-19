output "alb_sg_id" {
  description = "ID del Security Group del ALB"
  value       = aws_security_group.alb.id
}

output "backend_sg_id" {
  description = "ID del Security Group del backend"
  value       = aws_security_group.backend.id
}

output "database_sg_id" {
  description = "ID del Security Group de la base de datos"
  value       = aws_security_group.database.id
}

output "alb_allowed_ip_rules" {
  description = "Mapeo entre IPs permitidas y el ID de la regla de ingreso en el SG del ALB"
  value       = { for ip, rule in aws_security_group_rule.alb_ingress_http : ip => rule.id }
}

