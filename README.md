# eks-terraform

Terraform infrastructure for provisioning an Amazon EKS cluster on AWS.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.10`
- [AWS CLI](https://aws.amazon.com/cli/) configured with credentials and permissions to create S3 and EKS resources

## Project Structure

```text
.
└── bootstrap/   # S3 bucket for Terraform remote state backend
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
