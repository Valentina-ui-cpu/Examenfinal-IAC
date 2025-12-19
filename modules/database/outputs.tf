output "db_endpoint" {
  description = "Endpoint hostname de la base de datos"
  value       = aws_db_instance.this.address
}

output "db_port" {
  description = "Puerto de la base de datos"
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "Nombre de la base de datos"
  value       = aws_db_instance.this.db_name
}

output "db_engine" {
  description = "Motor de la base de datos"
  value       = aws_db_instance.this.engine
}

output "db_instance_id" {
  description = "ID de la instancia RDS"
  value       = aws_db_instance.this.id
}

