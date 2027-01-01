# eks-terraform

Terraform infrastructure for Amazon EKS cluster on AWS with managed node groups, Helm controllers, and CloudWatch monitoring.

## Prerequisites

- Terraform >= 1.10
- AWS CLI configured
- kubectl and helm CLIs

## Structure

```
bootstrap/           # S3 remote state backend
env/dev/             # Dev environment (VPC, EKS, add-ons, controllers)
modules/
  ├── vpc/           # VPC, subnets, NAT, IGW
  ├── eks/           # EKS cluster, node group, IAM roles
  ├── eks-addons/    # Pod Identity Agent, metrics-server
  └── eks-controllers/ # AWS Load Balancer Controller, Cluster Autoscaler
k8s/                 # Kubernetes manifests (deployment, service, ingress, HPA)
```

## Usage

### 1. Bootstrap (one-time)

```bash
cd bootstrap
terraform init
terraform apply
```

### 2. Deploy dev environment

```bash
cd env/dev
terraform init
terraform plan
terraform apply
```

### 3. Configure kubectl

```bash
aws eks update-kubeconfig --name meetkumar-shah-eks-dev --region ap-south-1
kubectl get nodes
kubectl get pods -n kube-system
```

### 4. Deploy application

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get svc
kubectl get ingress
```

### 5. Cleanup

```bash
cd env/dev
terraform destroy
```

## Configuration

Edit `env/dev/terraform.tfvars`:

- `aws_region`: AWS region (default: `ap-south-1`)
- `cluster_name`: EKS cluster name (default: `meetkumar-shah-eks-dev`)
- `cluster_version`: Kubernetes version (default: `1.35`)
- `instance_types`: Node instance type (default: `t3.small`)
- `desired_size`, `min_size`, `max_size`: Node scaling (default: 1, 1, 2)
- `log_retention_days`: CloudWatch log retention (default: 14)
- `public_access_cidrs`: IPs allowed to access the Kubernetes API (default: your IP)

## Notes

- Worker nodes run in private subnets with no public IPs.
- EKS control plane logs go to CloudWatch.
- Cluster Autoscaler and AWS Load Balancer Controller are deployed via Helm with Pod Identity.
- NAT Gateway and EKS control plane incur hourly charges; run `terraform destroy` when done.
