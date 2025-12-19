variable "region" {
  type    = string
  default = "us-east-1"
}

variable "env" {
  description = "Nombre del ambiente (dev, qa, prod)"
  type        = string
  default     = "dev"
}

variable "vpc_name" {
  type    = string
  default = "demo_vpc"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "private_subnets" {
  description = "Mapa nombre -> índice para subredes privadas"
  type        = map(number)
  default = {
    "private_subnet_1" = 1
    "private_subnet_2" = 2
    "private_subnet_3" = 3
  }
}

variable "public_subnets" {
  description = "Mapa nombre -> índice para subredes públicas"
  type        = map(number)
  default = {
    "public_subnet_1" = 1
    "public_subnet_2" = 2
    "public_subnet_3" = 3
  }
}

# ----- TIPOS DE DATOS COMPLEJOS (para cumplir rúbrica) -----
variable "servers" {
  description = "Configuración de servidores WebServer App1/App2"
  type = map(object({
    app  = string
    cpu  = number
    ram  = number
    os   = string
    disk = number
  }))

  default = {
    "WebServer-App1-A" = {
      app  = "App1"
      cpu  = 2
      ram  = 4
      os   = "linux"
      disk = 50
    }
    "WebServer-App1-B" = {
      app  = "App1"
      cpu  = 2
      ram  = 4
      os   = "linux"
      disk = 50
    }
    "WebServer-App1-C" = {
      app  = "App1"
      cpu  = 2
      ram  = 4
      os   = "linux"
      disk = 50
    }
    "WebServer-App2-A" = {
      app  = "App2"
      cpu  = 4
      ram  = 8
      os   = "windows"
      disk = 100
    }
    "WebServer-App2-B" = {
      app  = "App2"
      cpu  = 4
      ram  = 8
      os   = "windows"
      disk = 100
    }
  }
}

# Lista de IPs permitidas
variable "allowed_ips" {
  description = "Listado de CIDR que pueden acceder a la app (ej: \"TU_IP/32\")"
  type        = list(string)
  default     = []
}


# Configuración de Base de Datos

variable "db_engine" {
  description = "Motor de la BD (postgres o mysql)"
  type        = string
  default     = "postgres"

  validation {
    condition     = contains(["postgres", "mysql"], lower(var.db_engine))
    error_message = "db_engine debe ser 'postgres' o 'mysql'."
  }
}

variable "db_username" {
  description = "Usuario administrador de la BD"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Contraseña del administrador de la BD. Debe tener al menos 8 caracteres."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 8
    error_message = "db_password debe tener al menos 8 caracteres."
  }
}

variable "db_name" {
  description = "Nombre de la base de datos inicial"
  type        = string
  default     = "miAppDB"
}


# Frontend (S3)

variable "bucket_name" {
  description = "Nombre base para el bucket S3 estático. Ej: mi-app-estatica-nombre"
  type        = string
}

variable "enabled_frontend" {
  description = "Cuando es false, no se debe crear el bucket S3 del frontend"
  type        = bool
  default     = true
}


# Backend EC2

variable "instance_count" {
  description = "Número de instancias EC2 para el backend"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 5
    error_message = "instance_count debe estar entre 1 y 5."
  }
}

