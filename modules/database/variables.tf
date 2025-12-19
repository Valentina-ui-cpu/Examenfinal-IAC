# -------------------------
# Subnets
# -------------------------
variable "private_subnet_ids" {
  description = "Lista de IDs de subnets privadas donde se desplegará la base de datos"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "Lista de IDs de subnets públicas (compatibilidad si el módulo aún las usa)"
  type        = list(string)
  default     = []
}

# -------------------------
# Security Group
# -------------------------
variable "database_sg_id" {
  description = "ID del Security Group asociado a la base de datos"
  type        = string
}

# -------------------------
# Configuración de la Base de Datos
# -------------------------
variable "db_engine" {
  description = "Motor de base de datos (postgres o mysql)"
  type        = string
  default     = "postgres"

  validation {
    condition     = contains(["postgres", "mysql"], lower(var.db_engine))
    error_message = "db_engine debe ser 'postgres' o 'mysql'."
  }
}

variable "db_username" {
  description = "Usuario administrador de la base de datos"
  type        = string
}

variable "db_password" {
  description = "Password del usuario administrador de la base de datos"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Nombre inicial de la base de datos"
  type        = string
}

# -------------------------
# Tags
# -------------------------
variable "tags" {
  description = "Tags comunes aplicados a los recursos de la base de datos"
  type        = map(string)
  default     = {}
}

