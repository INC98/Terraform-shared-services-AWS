# outputs al crear los buckets de logs y artifacts, en este caso solo devuelve los nombres
output "logs_bucket_name" {
  value = module.logs_bucket.bucket_name # valor del output del modulo logs_bucket, en este caso el nombre del bucket creado
}

output "artifacts_bucket_name" {
  value = module.artifacts_bucket.bucket_name
}

output "api_url_parameter" {
  # nombre del parametro creado en el main.tf
  value = module.api_url_parameter.parameter_name
}

output "db_secret_name" {
  value = module.db_secret.secret_name
}

output "alerts_queue_name" {
  # nombre de la queue creada en el main.tf
  value = module.alerts_queue.queue_url
}

output "role_name" {
  value = module.app_role.role_name
}
