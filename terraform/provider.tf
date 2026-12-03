terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.0"
}

provider "aws" {

  region     = "us-east-1"

  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  s3_use_path_style = true

  # gracias a esto le digo que hable con floci y NO con aws en si ya que es en el puerto el cual esta corriendo floci
  endpoints {
    s3 = "http://localhost:4566"
    ssm = "http://localhost:4566"
    sqs = "http://localhost:4566"
    secretsmanager = "http://localhost:4566"
    iam = "http://localhost:4566"
  }
}