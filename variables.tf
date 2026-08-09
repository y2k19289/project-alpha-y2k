variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region to deploy resources"
}

variable "project_name" {
  type        = string
  default     = "project-alpha-y2k"
  description = "Project identifier used in default tags"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment name used in default tags"
}

variable "aws_s3_bucket_name" {
  type        = string
  default     = "y2k-project-alpha"
  description = "Name of the S3 bucket"
}

variable "tags" {
  type        = map(any)
  default     = {}
  description = "Optional and user defined map of tags assigned to all the resources"
}

variable "enable_versioning" {
  type        = bool
  default     = false
  description = "Set to true to enable bucket versioning"
}

variable "versioning" {
  type        = string
  default     = "Suspended"
  description = "Versioning state: Enabled or Suspended"
}

variable "enable_lifecycle" {
  type        = bool
  default     = false
  description = "Set to true to enable lifecycle expiration rule"
}

variable "s3_expiration" {
  type        = number
  default     = 90
  description = "Number of days after which objects expire"
}

variable "enable_logging" {
  type        = bool
  default     = false
  description = "Set to true to enable S3 access logging"
}

variable "logging_target_bucket" {
  type        = string
  default     = null
  description = "S3 bucket to store access logs"
}

variable "logging_target_prefix" {
  type        = string
  default     = "logs/"
  description = "Prefix for log object keys"
}

variable "enable_replication" {
  type        = bool
  default     = false
  description = "Set to true to enable S3 bucket replication"
}

variable "replication_role_arn" {
  type        = string
  default     = null
  description = "IAM role ARN for S3 replication"
}

variable "replication_destination_bucket" {
  type        = string
  default     = null
  description = "Destination bucket ARN for replication"
}

variable "replication_storage_class" {
  type        = string
  default     = "STANDARD"
  description = "Storage class for replicated objects"
}

variable "enable_notification" {
  type        = bool
  default     = false
  description = "Set to true to enable S3 Lambda event notification"
}

variable "lambda_function_arn" {
  type        = string
  default     = null
  description = "ARN of the Lambda function to notify"
}

variable "notification_events" {
  type        = list(string)
  default     = ["s3:ObjectCreated:*"]
  description = "S3 events that trigger the Lambda notification"
}

variable "notification_filter_prefix" {
  type        = string
  default     = ""
  description = "Object key prefix filter for notifications"
}

variable "notification_filter_suffix" {
  type        = string
  default     = ""
  description = "Object key suffix filter for notifications"
}
