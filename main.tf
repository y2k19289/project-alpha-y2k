provider "aws" {
  region = var.aws_region
}

module "resources" {
  source = "./resources"

  aws_region = var.aws_region
}
