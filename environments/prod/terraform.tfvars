################################################################################
# Prod Environment - Terraform Variables
################################################################################

project     = "myproject"
environment = "prod"
aws_region  = "us-east-1"

################################################################################
# VPC Configuration - Multi-AZ for Production
################################################################################

vpc_cidr             = "10.1.0.0/16"
public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs = ["10.1.11.0/24", "10.1.12.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]
enable_nat_gateway   = true

################################################################################
# Security Configuration
################################################################################

# Replace with your IP for SSH access (e.g., "203.0.113.0/32")
ssh_allowed_cidrs = []

################################################################################
# EC2 Configuration - Production Sizing
################################################################################

ami_id                = "ami-020cba7c55df1f615"
bastion_instance_type = "t3.micro"
private_instance_type = "t3.small"
bastion_volume_size   = 8
private_volume_size   = 20

create_bastion             = true
create_private_instance    = true
enable_detailed_monitoring = true

################################################################################
# Key Pair Configuration
################################################################################

# Do not save private key locally in production
# Use AWS Secrets Manager or similar for key management
save_private_key_locally = false
