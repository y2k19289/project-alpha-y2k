bucket         = "y2k-terraform-state-stage"
key            = "project-alpha-y2k/stage/terraform.tfstate"
region         = "us-east-1"
encrypt        = true
dynamodb_table = "y2k-terraform-locks-stage"
