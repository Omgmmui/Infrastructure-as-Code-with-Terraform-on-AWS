# Terraform AWS Infrastructure

Infrastructure as Code using Terraform for AWS. This project provisions and manages a complete AWS infrastructure stack including VPCs, subnets, EC2 instances, RDS databases, S3 buckets, and IAM roles.

## Project Structure

```
.
├── .github/
│   └── workflows/          # GitHub Actions CI/CD pipelines
├── .git-hooks/              # Custom git hooks
├── modules/
│   ├── compute/            # EC2, ASG, Launch Templates
│   ├── database/           # RDS PostgreSQL
│   ├── networking/         # VPC, Subnets, NAT Gateways
│   └── security/           # Security Groups, IAM
├── environments/
│   ├── dev/                # Development environment
│   ├── staging/           # Staging environment
│   └── prod/              # Production environment
├── backend-setup.tf        # S3/DynamoDB backend configuration
├── main.tf                 # Root module
├── provider.tf             # AWS provider configuration
├── variables.tf            # Root module variables
└── outputs.tf              # Root module outputs
```

## Prerequisites

- Terraform >= 1.5.0
- AWS CLI configured
- AWS Account with appropriate permissions

## Quick Start

### 1. Setup Backend (First Time)

```bash
# Initialize the S3 backend and DynamoDB table
terraform init
terraform apply -var-file="environments/dev/terraform.tfvars"
```

### 2. Deploy Infrastructure

```bash
# Initialize with backend
cd environments/dev
terraform init -backend-config="key=infra-project/dev/terraform.tfstate"

# Plan changes
terraform plan -var-file="terraform.tfvars"

# Apply changes
terraform apply -var-file="terraform.tfvars"
```

## Environments

| Environment | Instance Type | Multi-AZ | Min/Max ASG |
|-------------|---------------|----------|-------------|
| dev         | t3.micro      | No       | 1/2         |
| staging     | t3.small      | No       | 2/4         |
| prod        | t3.medium     | Yes      | 3/6         |

## Security Features

- All resources tagged with Environment, Owner, CostCentre, ManagedBy
- RDS encrypted at rest
- EC2 with IMDSv2 (HTTP tokens required)
- Security groups with least privilege access
- IAM roles with minimum required permissions
- `prevent_destroy` lifecycle on production resources

## CI/CD Pipeline

### Pull Request
- terraform fmt check
- terraform validate
- terraform plan (with PR comment)

### Merge to Main
- terraform fmt
- terraform validate
- terraform plan
- Manual approval (production)
- terraform apply

### Scheduled
- Drift detection (weekly)

## Pre-commit Hooks

Install pre-commit:
```bash
pip install pre-commit
pre-commit install
```

Hooks enabled:
- terraform fmt
- terraform docs
- tflint
- checkov

## Contributing

1. Create a feature branch
2. Make changes and test locally
3. Submit a pull request
4. Pipeline must pass before merge
5. Manual approval required for production
