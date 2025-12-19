variable "vpc_id" {
  description = "ID de la VPC donde se crean los recursos de backend"
  type        = string
}

variable "private_subnet_ids" {
  description = "Lista de subnets privadas para las instancias backend"
  type        = list(string)
}

variable "backend_sg_id" {
  description = "Security Group ID para las instancias backend"
  type        = string
}

variable "ami_id" {
  description = "AMI a utilizar para las instancias backend"
  type        = string
}

variable "instance_count" {
  description = "Número de instancias EC2 del backend (opcional)"
  type        = number
  default     = null
}

variable "env" {
  description = "Nombre del ambiente (dev, qa, prod)"
  type        = string
}

# 🚀 Esta es la clave según rúbrica
variable "servers" {
  description = "Mapa de servidores y sus características"
  type = map(object({
    app  = string
    cpu  = number
    ram  = number
    os   = string
    disk = number
  }))
}
variable "tags" {
  description = "Tags comunes aplicados a los recursos del backend"
  type        = map(string)
  default     = {}
}

