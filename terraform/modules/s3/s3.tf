# bucket para logs y artifacts
resource "aws_s3_bucket" "this" { # el this es para que el modulo pueda crear multiples buckets, en el main le asigno el nombre
  # configuraciones del bucket
  bucket = var.bucket_name # nombre del bucket como variable, en el main se le asigna el valor
  tags = var.tags
}
