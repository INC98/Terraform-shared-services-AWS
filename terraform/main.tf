# ------------------ Buckets ------------------
module "logs_bucket" { # nombre del modulo, es como un alias para poder llamarlo
  source = "./modules/s3" # ruta del modulo
  bucket_name = "company-logs-bucket" # nombre del bucket que se le pasa al modulo
  tags = local.common_tags
}

module "artifacts_bucket" { # nombre del modulo, es como un alias para poder llamarlo
  source = "./modules/s3" # ruta del modulo
  bucket_name = "company-artifacts-bucket" # nombre del bucket que se le pasa al modulo
  tags = local.common_tags
}
# ---------------------------------------------

# parameter store para guardar url
module "api_url_parameter" {

  source = "./modules/parameter-store"

  parameter_name  = "/shared/api-url"
  parameter_type  = "String"
  parameter_value = "https://api.company.com"

}
# ------------------ Secret y secret version ------------------
module "db_secret" {

  source = "./modules/secrets"

  secret_name  = "db-password"
  secret_value = "super-secret-password"
  tags = local.common_tags
}
# -------------------------------------------------------------

module "alerts_queue" {
  source = "./modules/SQS"
  queue_name = "alerts-queue"
  tags = local.common_tags
}

# ------------------ Rol y Policys ------------------
module "app_role" {

  source = "./modules/iam"

  role_name   = "app-read-secrets-role"
  policy_name = "read-secrets-policy"
  secret_arn  = module.db_secret.secret_arn # tomo el output del modulo de secrets para pasarlo al modulo de iam
  tags = local.common_tags
}

# -------------------------------------------------------------
