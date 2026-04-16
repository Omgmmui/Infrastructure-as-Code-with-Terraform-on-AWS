variable "environment" {
  description = "Environment name"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "cost_centre" {
  description = "Cost centre"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "bucket_name" {
  description = "S3 bucket name"
  type        = string
}

variable "versioning" {
  description = "Enable versioning"
  type        = bool
  default     = true
}

variable "lifecycle_rules" {
  description = "Lifecycle rules configuration"
  type = list(object({
    id                                 = string
    enabled                            = bool
    expiration_days                    = number
    noncurrent_version_expiration_days = number
  }))
  default = []
}
