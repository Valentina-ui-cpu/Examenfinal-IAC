variable "bucket_name" {
  description = "Nombre del bucket S3 para el sitio estático"
  type        = string
}
variable "tags" {
  description = "Tags comunes aplicados a los recursos del frontend"
  type        = map(string)
  default     = {}
}

