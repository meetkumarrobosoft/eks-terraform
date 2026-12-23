# eks-terraform

Terraform infrastructure for provisioning an Amazon EKS cluster on AWS.

## Prerequisites

- Terraform `>= 1.10`
- AWS CLI configured with credentials

## Structure

```text
.
├── bootstrap/      # S3 remote state backend
└── modules/
    └── vpc/        # VPC networking module for EKS
```

## Usage

### 1. Bootstrap remote state backend

```bash
cd bootstrap
terraform init
terraform apply
```

### 2. Modules

- `modules/vpc/` — Reusable VPC networking module (VPC, public/private subnets across AZs, IGW, NAT Gateway, and route tables) for the EKS stack.
