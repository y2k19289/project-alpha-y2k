module "s3_project_alpha" {
  source = "git::https://github.com/y2k19289/iac-y2k-s3-wrapper.git?ref=0.0.1"

  aws_region = var.aws_region

  aws_s3_bucket_name = "y2k-project-alpha-${local.global_service_suffix}"
  tags = {
    project     = "project-alpha-y2k"
    environment = "dev"
    managed_by  = "terraform"
  }

  enable_versioning = false
  versioning        = "Suspended"

  enable_lifecycle = true
  s3_expiration    = 90

  enable_logging        = false
  logging_target_bucket = null
  logging_target_prefix = "logs/"

  enable_replication             = false
  replication_role_arn           = null
  replication_destination_bucket = null
  replication_storage_class      = "STANDARD"

  enable_notification        = false
  lambda_function_arn        = null
  notification_events        = ["s3:ObjectCreated:*"]
  notification_filter_prefix = ""
  notification_filter_suffix = ""
}

