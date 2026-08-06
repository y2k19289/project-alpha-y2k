output "s3_bucket_name" {
	description = "Name of the deployed S3 bucket"
	value       = "y2k-project-alpha"
}

output "s3_bucket_arn" {
	description = "ARN of the deployed S3 bucket"
	value       = "arn:${data.aws_partition.current.partition}:s3:::y2k-project-alpha"
}

output "aws_region" {
	description = "AWS region used by this resources module"
	value       = data.aws_region.current.name
}
