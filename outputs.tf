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
