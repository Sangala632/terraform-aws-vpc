## Terraform AWS VPC Module

This module creates a **VPC** with **public**, **private**, and **database** subnets across **two Availability Zones**, plus:

- Internet Gateway (IGW)
- NAT Gateway (with Elastic IP) for outbound access from private/database subnets
- Route tables + associations
- Optional VPC peering with the **default VPC** (and routes on both sides)

### What it creates (flow)

High-level creation order:

- **1) Discover AZs**: reads available AZs and uses the first 2
- **2) Network base**: VPC → Internet Gateway
- **3) Subnets**: public/private/database subnets in 2 AZs
- **4) Egress**: Elastic IP → NAT Gateway (in the first public subnet)
- **5) Routing**:
  - Public route table → `0.0.0.0/0` via IGW
  - Private + Database route tables → `0.0.0.0/0` via NAT Gateway
  - Route table associations for each subnet
- **6) (Optional) VPC peering**: create peering to default VPC + add routes in all route tables, including default VPC main route table

Diagram (simplified):

```text
VPC (cidr_block)
├─ IGW ── Public RT ── 0.0.0.0/0 → IGW
│   ├─ Public Subnet (AZ-a) ─┐
│   └─ Public Subnet (AZ-b) ─┴─ NAT GW (in Public[0]) ← EIP
├─ Private RT ── 0.0.0.0/0 → NAT GW
│   ├─ Private Subnet (AZ-a)
│   └─ Private Subnet (AZ-b)
└─ Database RT ── 0.0.0.0/0 → NAT GW
    ├─ Database Subnet (AZ-a)
    └─ Database Subnet (AZ-b)
```

### Usage

```hcl
module "vpc" {
  source = "../terraform-aws-vpc"

  project     = "roboshop"
  environment = "dev"

  # Optional
  cidr_block = "10.0.0.0/16"

  # Required (provide 2 CIDRs each to match the 2 AZs used)
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24"]
  database_subnet_cidrs = ["10.0.21.0/24", "10.0.22.0/24"]

  # Optional: tags
  vpc_tags              = {}
  igw_tags              = {}
  public_subnet_tags     = {}
  private_subnet_tags    = {}
  database_subnet_tags   = {}
  Eip_tags              = {}
  Nat_tags              = {}
  public_route_table    = {}
  private_route_table   = {}
  database_route_table  = {}

  # Optional: VPC peering to default VPC
  is_peering_required = false
  vpc_peering_tags    = {}
}
```

Then run:

```bash
terraform init
terraform plan
terraform apply
```

### Inputs

- **`project` (required)**: Project name (used in names/tags)
- **`environment` (required)**: Environment name (used in names/tags)
- **`cidr_block` (optional)**: VPC CIDR. Default: `10.0.0.0/16`

- **`public_subnet_cidrs` (required)**: List of public subnet CIDRs (recommended length = 2)
- **`private_subnet_cidrs` (required)**: List of private subnet CIDRs (recommended length = 2)
- **`database_subnet_cidrs` (required)**: List of database subnet CIDRs (recommended length = 2)

- **`vpc_tags`, `igw_tags` (optional)**: Extra tags for VPC / IGW
- **`public_subnet_tags`, `private_subnet_tags`, `database_subnet_tags` (optional)**: Extra tags for subnets
- **`Eip_tags`, `Nat_tags` (optional)**: Extra tags for EIP / NAT Gateway
- **`public_route_table`, `private_route_table`, `database_route_table` (optional)**: Extra tags for route tables

- **`is_peering_required` (optional)**: Whether to peer this VPC with the AWS account’s **default VPC**. Default: `false`
- **`vpc_peering_tags` (optional)**: Extra tags for the peering connection

### Outputs

- **`vpc_id`**: Created VPC ID
- **`public_subnet_ids`**: Public subnet IDs
- **`private_subnet_ids`**: Private subnet IDs
- **`database_subnet_ids`**: Database subnet IDs

### Notes / gotchas

- This module uses the **first 2 available AZs** in the region (`slice(..., 0, 2)`). Provide **at least 2 CIDRs** in each subnet CIDR list to avoid index issues.
- NAT Gateway is created in **`public_subnet_ids[0]`**.

### Cleanup

```bash
terraform destroy
```
