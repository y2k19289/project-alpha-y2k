locals {
  # Optional: place a config.auto.tfvars.json in the root to centralize values.
  config_from_file = fileexists("${path.root}/config.auto.tfvars.json") ? jsondecode(file("${path.root}/config.auto.tfvars.json")) : {}
}
