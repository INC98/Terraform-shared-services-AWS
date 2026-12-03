# Terraform Shared Services Platform AWS

Infrastructure as Code project built with Terraform and Floci.

## Overview

This project implements a shared services platform using reusable Terraform modules.

The infrastructure includes:

- S3 bucket for logs
- S3 bucket for artifacts
- AWS Systems Manager Parameter Store
- AWS Secrets Manager
- Amazon SQS Queue
- IAM Role and Policy

The project was developed to learn Terraform best practices such as modularization, reusable configuration, state management and inter-module communication.

---

## Architecture

Shared Services Platform

├── S3 Logs Bucket
├── S3 Artifacts Bucket
├── Parameter Store
├── Secrets Manager
├── SQS Queue
└── IAM Role & Policy

---

## Project Structure

terraform/

├── modules/
│   ├── iam/
│   ├── parameter-store/
│   ├── s3/
│   ├── secrets/
│   └── sqs/
│
├── locals.tf
├── main.tf
├── outputs.tf
├── provider.tf
└── variables.tf

---

## Terraform Concepts Used

- Providers
- Resources
- Variables
- Locals
- Outputs
- Modules
- Terraform State
- terraform state mv
- Common Tags
- Least Privilege IAM Policies
- Inter-module communication

---

## Key Learnings

- Infrastructure modularization
- State management
- Refactoring infrastructure without recreation
- Sharing information through outputs
- Building reusable modules
- Centralizing configuration with variables and locals
- Applying common tags across infrastructure

---

## How to Run

Initialize Terraform:

```bash
terraform init
