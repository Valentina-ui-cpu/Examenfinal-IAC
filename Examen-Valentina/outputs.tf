output "Application_URL" {
  description = "URL pública para acceder a la aplicación"
  value       = "http://${module.loadbalancer.alb_dns_name}"
}

output "Database_Endpoint" {
  description = "Endpoint (Host) para conectar tu IDE (DBeaver/Workbench, etc.)"
  value       = module.database.db_endpoint
}

output "Database_Port" {
  description = "Puerto para la conexión a la BD"
  value       = module.database.db_port
}

output "Database_Username" {
  description = "Usuario de la BD"
  value       = var.db_username
  sensitive   = true
}

# Frontend S3: sólo si enabled_frontend = true
output "Static_Site_S3_URL" {
  description = "URL del sitio estático (S3). Sube un 'index.html' y visítala."
  value       = var.enabled_frontend ? "http://${module.frontend[0].s3_website_url}" : null
}

output "S3_Bucket_Name_For_Upload" {
  description = "Nombre del Bucket S3 donde debes subir tu index.html y la imagen"
  value       = var.enabled_frontend ? module.frontend[0].s3_bucket_name : null
}

# IDs de las instancias EC2 del backend (usa count = var.instance_count)
output "Backend_Instance_IDs" {
  description = "IDs de las instancias EC2 del backend"
  value       = module.backendapp.instance_ids
}

# Cantidad de IPs permitidas (usa length())
output "Allowed_IPs_Count" {
  description = "Cantidad de IPs permitidas para acceder a la aplicación"
  value       = length(var.allowed_ips)
}

# Mapeo IP -> ID de regla de SG (creado con for_each en el módulo securitygroups)
output "ALB_Allowed_IP_Rules" {
  description = "Mapeo entre IPs permitidas y IDs de reglas de seguridad en el ALB"
  value       = module.securitygroups.alb_allowed_ip_rules
}
