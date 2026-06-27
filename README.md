# 🚀 Terraform + GitHub Actions + AWS Lambda CI/CD Pipeline

This project demonstrates an end-to-end **Infrastructure as Code (IaC)** and **CI/CD pipeline** using Terraform, GitHub Actions, and AWS. It provisions and deploys a serverless AWS Lambda function with remote state management and automated deployments.

---

## 📌 Architecture Overview

- **Terraform** provisions AWS infrastructure
- **AWS Lambda** runs a simple serverless function
- **S3 Remote Backend** stores Terraform state
- **GitHub Actions** automates plan/apply on push
- **IAM Roles** enable secure deployment from CI/CD

---

## 🧰 Tech Stack

- Terraform (Infrastructure as Code)
- AWS (Lambda, IAM, S3)
- GitHub Actions (CI/CD)
- AWS IAM (least privilege roles)
- Remote State (S3 backend with locking)

---

## 📁 Project Structure

```text
terraform-gha-aws/
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── backend.tf
│   └── modules/
│       └── lambda/
│           ├── main.tf
│           ├── variables.tf
│           └── outputs.tf
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
└── README.md
```
---

## ⚙️ Features

### Infrastructure
- AWS Lambda function deployed via Terraform
- IAM role with execution permissions
- Modular Terraform structure
- Remote state stored in S3

### CI/CD Pipeline
- Automated `terraform fmt`, `init`, `plan`, `apply`
- Runs on GitHub Actions
- Uses IAM role authentication (secure deployment)

### State Management
- Terraform state stored in **S3 bucket**
- State locking enabled via **S3 lockfile mechanism**
- Prevents concurrent pipeline execution issues

---

## 🔐 Security Design

- No hardcoded AWS credentials in code
- IAM roles used for deployment access
- Least-privilege access model for Terraform execution
- Remote state secured in private S3 bucket

---

## 🚀 GitHub Actions Workflow

On every push to `main`:

1. Checkout repository
2. Setup Terraform
3. Run formatting check
4. Initialize backend (S3 remote state)
5. Run `terraform plan`
6. Apply changes automatically
