# eks-terraform

Terraform infrastructure for provisioning an Amazon EKS cluster on AWS.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.10`
- [AWS CLI](https://aws.amazon.com/cli/) configured with credentials and permissions to create S3 and EKS resources

## Project Structure

```text
.
├── bootstrap/   # S3 bucket for Terraform remote state backend
└── modules/
    └── vpc/     # VPC networking module for EKS (VPC, subnets, IGW, NAT, route tables)
        ├── main.tf       # VPC, subnets, Internet/NAT gateways, and route tables
        ├── locals.tf     # Availability Zone selection and subnet CIDR maps
        ├── variables.tf  # Module inputs
        ├── outputs.tf    # Module outputs (VPC and subnet IDs)
        └── versions.tf   # Required providers (hashicorp/aws >= 6.0)
```

## Bootstrap (Remote State Backend)

Creates an encrypted, versioned, private S3 bucket (with a random suffix for global uniqueness) to store Terraform state for the main EKS stack.

```bash
cd bootstrap
terraform init
terraform plan
terraform apply
```

### Variables

| Name | Description | Default |
| --- | --- | --- |
| `aws_region` | AWS region for backend resources | `ap-south-1` |
| `prefix` | Lowercase prefix for the S3 bucket name | `meetkumar` |
| `s3_bucket` | Base name for the S3 state bucket | `eks-tfstate` |
| `environment_name` | Environment tag (`dev`, `staging`, `prod`) | `dev` |

### Outputs

| Name | Description |
| --- | --- |
| `s3_bucket_name` | Name of the S3 bucket used for the Terraform remote state backend |

## Modules

### VPC Networking (`modules/vpc/`)

Reusable networking module for EKS, located in the `modules/vpc/` folder. Creates:

- VPC (with DNS hostnames and DNS support)
- Public and private subnets spread across multiple Availability Zones (tagged for Kubernetes load-balancer discovery)
- Internet Gateway, Elastic IP, and a single NAT Gateway for private subnet egress
- Public route table (via IGW) and private route table (via NAT), associated with their subnets

Inside `modules/vpc/`:

- `main.tf` — VPC, public/private subnets, Internet Gateway, Elastic IP, NAT Gateway, and route tables/associations
- `locals.tf` — picks the required number of Availability Zones and builds public/private subnet CIDR maps from the VPC CIDR
- `variables.tf` — module inputs (see Variables below)
- `outputs.tf` — module outputs (see Outputs below)
- `versions.tf` — required AWS provider (`hashicorp/aws >= 6.0`)

This module is called from the root EKS stack (to be added).

#### Variables

| Name | Description | Default |
| --- | --- | --- |
| `aws_region` | AWS region where the VPC and subnets will be created | — (required) |
| `availability_zone_count` | Number of Availability Zones to spread subnets across | `2` |
| `environment_name` | Environment name used for resource naming and tagging, e.g. `dev`, `staging`, `prod` | — (required) |
| `tags` | Tags to apply to all resources created by this module | — (required) |
| `cidr_block` | CIDR block for the VPC, e.g. `10.0.0.0/16` | — (required) |
| `subnet_newbits` | Number of new bits to add to the VPC CIDR to generate subnets (e.g. `8` means `/24` from `/16`) | `8` |
| `cluster_name` | Name of the EKS cluster, used for Kubernetes subnet discovery tags | — (required) |

#### Outputs

| Name | Description |
| --- | --- |
| `vpc_id` | ID of the VPC |
| `public_subnet_ids` | IDs of the public subnets |
| `private_subnet_ids` | IDs of the private subnets |
| `public_subnet_map` | Map of Availability Zone name to public subnet ID |
| `private_subnet_map` | Map of Availability Zone name to private subnet ID |
