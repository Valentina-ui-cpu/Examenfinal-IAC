output "s3_bucket_name" {
  description = "Nombre del bucket S3 del frontend"
  value       = aws_s3_bucket.frontend.bucket
}

output "s3_website_url" {
  description = "Endpoint HTTP del sitio estático en S3"
  value       = aws_s3_bucket_website_configuration.frontend.website_endpoint
}
