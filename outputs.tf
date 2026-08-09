output "aws_account_id" {
  description = "AWS account used for deployment"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_region" {
  description = "AWS region used for deployment"
  value       = data.aws_region.current.name
}

output "s3_bucket_name" {
  description = "S3 bucket deployed by the module chain"
  value       = module.resources.s3_bucket_name
}

output "iam_role_name" {
  description = "IAM role deployed by the module chain"
  value       = module.resources.iam_role_name
}

output "iam_role_arn" {
  description = "IAM role ARN deployed by the module chain"
  value       = module.resources.iam_role_arn
}

output "iam_user_name" {
  description = "IAM user deployed by the module chain"
  value       = module.resources.iam_user_name
}

output "iam_user_arn" {
  description = "IAM user ARN deployed by the module chain"
  value       = module.resources.iam_user_arn
}

output "iam_policy_name" {
  description = "IAM policy deployed by the module chain"
  value       = module.resources.iam_policy_name
}

output "iam_policy_arn" {
  description = "IAM policy ARN deployed by the module chain"
  value       = module.resources.iam_policy_arn
}
