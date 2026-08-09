output "s3_bucket_name" {
  description = "Name of the deployed S3 bucket"
  value       = module.s3_project_alpha.bucket_name
}

output "s3_bucket_arn" {
  description = "ARN of the deployed S3 bucket"
  value       = module.s3_project_alpha.bucket_arn
}

output "aws_region" {
  description = "AWS region used by this resources module"
  value       = data.aws_region.current.name
}

output "iam_role_name" {
  description = "Name of the deployed IAM role"
  value       = module.iam_project_alpha.iam_role_name
}

output "iam_role_arn" {
  description = "ARN of the deployed IAM role"
  value       = module.iam_project_alpha.iam_role_arn
}

output "iam_user_name" {
  description = "Name of the deployed IAM user"
  value       = module.iam_project_alpha.iam_user_name
}

output "iam_user_arn" {
  description = "ARN of the deployed IAM user"
  value       = module.iam_project_alpha.iam_user_arn
}

output "iam_policy_name" {
  description = "Name of the deployed IAM policy"
  value       = module.iam_project_alpha.iam_policy_name
}

output "iam_policy_arn" {
  description = "ARN of the deployed IAM policy"
  value       = module.iam_project_alpha.iam_policy_arn
}
