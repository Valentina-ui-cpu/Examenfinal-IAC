variable "vpc_id" {
  description = "ID de la VPC donde se crean los Security Groups"
  type        = string
}

variable "allowed_ips" {
  description = "Listado de CIDR que pueden acceder al ALB (ej: [\"1.2.3.4/32\"])"
  type        = list(string)
  default     = []
}

variable "db_port" {
  description = "Puerto de la base de datos (3306 MySQL, 5432 Postgres, etc.)"
  type        = number
  default     = 5432
}

variable "tags" {
  description = "Tags comunes aplicados a los Security Groups"
  type        = map(string)
  default     = {}
}

