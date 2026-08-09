data "aws_iam_policy_document" "project_alpha_iam_policy" {
  statement {
    effect = "Allow"
    actions = [
      "s3:ListBucket",
      "s3:GetObject"
    ]
    resources = [
      "arn:${data.aws_partition.current.partition}:s3:::y2k-project-alpha-${local.global_service_suffix}",
      "arn:${data.aws_partition.current.partition}:s3:::y2k-project-alpha-${local.global_service_suffix}/*"
    ]
  }
}

module "iam_project_alpha" {
  source = "git::https://github.com/y2k19289/iac-y2k-iam.git?ref=0.0.1"

  iam_role_name        = "project-alpha-y2k-role-${local.global_service_suffix}"
  assume_role_services = ["ec2.amazonaws.com", "lambda.amazonaws.com"]
  iam_user_name        = "project-alpha-y2k-user-${local.global_service_suffix}"
  create_login_profile = false

  iam_policy_name          = "project-alpha-y2k-policy-${local.global_service_suffix}"
  iam_policy_description   = "Project Alpha IAM policy"
  iam_policy_document_json = data.aws_iam_policy_document.project_alpha_iam_policy.json

  attach_policy_to_role = true
  attach_policy_to_user = true

  role_managed_policy_arns = [
    "arn:${data.aws_partition.current.partition}:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  ]
  user_managed_policy_arns = []

  tags = {
    project     = "project-alpha-y2k"
    environment = "dev"
    managed_by  = "terraform"
  }
}
