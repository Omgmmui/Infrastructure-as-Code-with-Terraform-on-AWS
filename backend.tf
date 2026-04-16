terraform {
  backend "s3" {
    encrypt        = true
    bucket         = "terraform-state-${replace(var.project_name, "_", "-")}"
    key            = "environments/${var.environment}/terraform.tfstate"
    region         = var.region
    dynamodb_table = "terraform-state-lock"
  }

  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "infra-project"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
