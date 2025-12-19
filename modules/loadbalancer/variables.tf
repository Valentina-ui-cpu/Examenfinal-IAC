variable "alb_sg_id" {
  description = "ID del Security Group del ALB"
  type        = string
}

variable "public_subnet_ids" {
  description = "Lista de subnets públicas donde se despliega el ALB"
  type        = list(string)
}

variable "backend_target_group_arn" {
  description = "ARN del Target Group del backend"
  type        = string
}

variable "tags" {
  description = "Tags comunes aplicados al Load Balancer"
  type        = map(string)
  default     = {}
}

