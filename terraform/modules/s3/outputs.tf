# output para mostrar el nombre del bucket creado
output "bucket_name" {
  value = aws_s3_bucket.this.bucket # expongo el nombre del bucket creado
}