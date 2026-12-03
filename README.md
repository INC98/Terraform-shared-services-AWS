# Terraform Shared Services Platform - AWS

Infrastructure as Code (IaC) project built with Terraform and Floci (local AWS emulator).

This project demonstrates how to design and manage a reusable Shared Services Platform using Terraform modules and AWS services.

---

## Architecture

The platform provides common infrastructure services that could be consumed by multiple applications.

```text
                    Shared Services Platform

         +-----------------------------------+
         |          IAM Role & Policy        |
         +-----------------------------------+
                        |
                        v

         +-----------------------------------+
         |        AWS Secrets Manager        |
         +-----------------------------------+

         +-----------------------------------+
         |     AWS Systems Manager (SSM)     |
         |         Parameter Store           |
         +-----------------------------------+

         +-----------------------------------+
         |             SQS Queue             |
         +-----------------------------------+

                 +-----------------+
                 |                 |
                 v                 v

      +------------------+   +----------------------+
      |   Logs Bucket    |   |   Artifacts Bucket   |
      +------------------+   +----------------------+
```

---

## Services Implemented

### Amazon S3

- Logs Bucket
- Artifacts Bucket

### AWS Systems Manager Parameter Store

- Centralized application configuration

### AWS Secrets Manager

- Secure storage of sensitive values

### Amazon SQS

- Messaging queue for application alerts

### AWS IAM

- IAM Role
- IAM Policy
- Least-privilege access to Secrets Manager

---

## Project Structure

```text
terraform-shared-services/

├── floci/
│   └── docker-compose.yml
│
├── terraform/
│   ├── locals.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── variables.tf
│   │
│   └── modules/
│       ├── iam/
│       ├── parameter-store/
│       ├── s3/
│       ├── secrets/
│       └── sqs/
│
├── .gitignore
└── README.md
```

---

## Terraform Concepts Demonstrated

- Providers
- Resources
- Variables
- Locals
- Outputs
- Modules
- State Management
- `terraform state mv`
- Common Tags
- Least Privilege
- Infrastructure Refactoring
- Inter-module Communication

---

## Running the Project

Initialize Terraform:

```bash
terraform init
```

Review the execution plan:

```bash
terraform plan
```

Apply infrastructure changes:

```bash
terraform apply
```

---

## Local Environment

This project uses Floci to emulate AWS services locally.

Start the environment:

```bash
cd floci
docker compose up -d
```
