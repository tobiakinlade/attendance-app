variable "aws_region" {
  description = "AWS region for bootstrap resources"
  type        = string
  default     = "eu-west-2"
}

variable "github_repository" {
  description = "GitHub repository allowed to assume the bootstrap roles"
  type        = string
  default     = "tobiakinlade/attendance-app"
}

variable "state_bucket_name" {
  description = "Existing S3 bucket used for Terraform state"
  type        = string
  default     = "attendance-app-s3-backend"
}

variable "state_lock_table_name" {
  description = "Existing DynamoDB table used for Terraform state locking"
  type        = string
  default     = "attendance-app-state-lock"
}
