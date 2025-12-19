variable "vpc_name" {
  description = "Nombre de la VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR base de la VPC"
  type        = string
}

variable "public_subnets" {
  description = "Mapa nombre -> índice para subredes públicas"
  type        = map(number)
}

variable "private_subnets" {
  description = "Mapa nombre -> índice para subredes privadas"
  type        = map(number)
}

variable "tags" {
  description = "Tags comunes aplicados a los recursos de la VPC"
  type        = map(string)
  default     = {}
}

