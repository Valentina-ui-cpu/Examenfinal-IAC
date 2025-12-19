output "alb_dns_name" {
  description = "DNS público del ALB para acceder a la aplicación"
  value       = aws_lb.this.dns_name
}

