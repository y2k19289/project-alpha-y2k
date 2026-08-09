locals {
  tags = var.tags

  # Example: us-east-1 -> use1
  region_parts          = split("-", var.aws_region)
  global_service_suffix = length(local.region_parts) >= 3 ? "${substr(local.region_parts[0], 0, 1)}${substr(local.region_parts[1], 0, 1)}${local.region_parts[length(local.region_parts) - 1]}" : replace(var.aws_region, "-", "")
}
