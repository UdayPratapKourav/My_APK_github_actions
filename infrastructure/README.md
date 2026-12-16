# Terraform infrastructure

The `environments/dev` configuration creates an ECR repository and an Amazon
Linux 2023 EC2 deployment host. The host has Docker installed, can pull images
from the created repository, and can be managed through AWS Systems Manager.

The AWS provider uses region `ap-southeast-2` and the local AWS CLI profile
`Admin`. The configuration selects the account's default VPC and one of its
subnets unless `vpc_id` and `subnet_id` are set.

From the repository root, initialize and review the plan with:

```sh
terraform -chdir=infrastructure/environments/dev init
terraform -chdir=infrastructure/environments/dev plan
```

Set environment-specific values in a local `terraform.tfvars` file in
`environments/dev` before planning. Terraform apply creates AWS resources that
may incur charges. HTTP port 80 is public by default; set
`allowed_http_cidrs` to restrict access.
