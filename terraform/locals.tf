# datos agrupados que se pueden usar en todo el proyecto, como tags comunes para todos los recursos
locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}