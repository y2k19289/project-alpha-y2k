# project-alpha-y2k

## Terraform Backend (Stage)

This project uses an S3 backend with DynamoDB locking.

Initialize Terraform for the stage environment with:

```bash
terraform init -backend-config="backend-stage.hcl" -reconfigure
```