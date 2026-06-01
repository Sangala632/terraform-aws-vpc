# terraform-aws-vpc

Overview
Terraform code to provision VPCs, subnets, and routing used by Roboshop services.

Why this exists
Provides repeatable networking foundation required for all cloud environments.

Workflows
- Configure CIDR, subnets, and routing
- terraform apply to create/update VPC

Actions (quick start)
1. Edit variables.tf to match environment CIDR.
2. terraform init && terraform apply

Key files
- vpc.tf, variables.tf, data.tf, readme.MD

Notes
- Plan IP allocations before applying to avoid overlaps.
