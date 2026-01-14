# Terraform Infrastructure - Production Ready

Modular, production-ready Terraform infrastructure for AWS with VPC, EC2, Security Groups, and Key Pair management.

## 📁 Directory Structure

```
Terraform/
├── modules/                    # Reusable Terraform modules
│   ├── vpc/                    # VPC, subnets, NAT Gateway, route tables
│   ├── security-groups/        # Bastion and private EC2 security groups
│   ├── ec2/                    # Bastion and private EC2 instances
│   └── key-pair/               # SSH key pair generation
├── environments/               # Environment-specific configurations
│   ├── dev/                    # Development environment
│   └── prod/                   # Production environment
└── README.md
```

## 🚀 Quick Start

### Prerequisites

- Terraform >= 1.0.0
- AWS CLI configured with appropriate credentials
- AWS account with necessary permissions

### Deploy Development Environment

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

### Deploy Production Environment

```bash
cd environments/prod
terraform init
terraform plan
terraform apply
```

## 🔧 Configuration

Each environment has its own `terraform.tfvars` file. Key variables:

| Variable | Description | Dev Default | Prod Default |
|----------|-------------|-------------|--------------|
| `project` | Project name for tagging | myproject | myproject |
| `vpc_cidr` | VPC CIDR block | 10.0.0.0/16 | 10.1.0.0/16 |
| `availability_zones` | AZs for deployment | 1 AZ | 2 AZs |
| `ssh_allowed_cidrs` | IPs allowed for SSH | 0.0.0.0/0 | [] |
| `enable_detailed_monitoring` | CloudWatch detailed monitoring | false | true |

## 🔒 Production Features

- ✅ **IMDSv2 enforced** on all EC2 instances
- ✅ **Encrypted EBS volumes** by default
- ✅ **Multi-AZ support** in production
- ✅ **Separate security group rules** for granular control
- ✅ **Variable validation** to prevent invalid configurations
- ✅ **Consistent tagging** across all resources
- ✅ **Version constraints** for Terraform and providers

## 📦 Modules

### VPC Module
Creates VPC with public/private subnets, Internet Gateway, NAT Gateway, and route tables.

### Security Groups Module
Creates security groups for bastion host and private EC2 instances with separate ingress/egress rules.

### EC2 Module
Provisions bastion host and private EC2 instances with IMDSv2 and encrypted volumes.

### Key Pair Module
Generates RSA key pair and optionally saves private key locally.

## 🔐 Remote State (Recommended)

For production, configure S3 backend in `backend.tf`:

```hcl
terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}
```

## 📤 Outputs

After deployment, you'll get:

- VPC ID and subnet IDs
- Bastion host public IP
- Private instance private IP
- SSH connection command

## ⚠️ Important Notes

1. **SSH Access**: Update `ssh_allowed_cidrs` with your IP address
2. **AMI ID**: Update `ami_id` for your region
3. **Production**: Never use `0.0.0.0/0` for SSH in production
4. **Keys**: Do not commit `.pem` files to version control
