
# Región y ambiente

region = "us-east-1"
env    = "dev"


# VPC

vpc_name = "eva3-vpc"
vpc_cidr = "10.0.0.0/16"


# Frontend S3

# El nombre será sanitizado en main.tf (lower + replace + length)
bucket_name      = "eva3-frontend-dev-valentina"
enabled_frontend = true


# Backend EC2

instance_count = 2


# Seguridad

# IP pública desde donde accederás a la aplicación
allowed_ips = [
  "190.46.120.155/32",
]


# Base de Datos

db_engine   = "postgres"
db_username = "dbuser"
db_password = "Valentina.1234$"
db_name     = "Examendb"

