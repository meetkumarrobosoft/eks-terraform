# eks-terraform

Terraform infrastructure for provisioning an Amazon EKS cluster on AWS.

## Prerequisites

- Terraform `>= 1.10`
- AWS CLI configured with credentials

## Structure

```text
.
├── bootstrap/      # S3 remote state backend
├── env/
│   └── dev/        # Dev environment: wires the modules together
└── modules/
    ├── vpc/        # VPC networking (VPC, subnets, IGW, NAT, route tables)
    └── eks/        # EKS cluster and cluster IAM role
```

## Usage

### 1. Bootstrap remote state backend

```bash
cd bootstrap
terraform init
terraform apply
```

### 2. Dev environment

```bash
cd env/dev
terraform init
terraform plan
terraform apply
```

Destroy when finished testing, since the NAT Gateway and EKS control plane bill hourly:

```bash
terraform destroy
```
