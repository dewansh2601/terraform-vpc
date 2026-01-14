################################################################################
# Dev Environment - Terraform Variables
################################################################################

project     = "myproject"
environment = "dev"
aws_region  = "us-east-1"

################################################################################
# VPC Configuration
################################################################################

vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24"]
private_subnet_cidrs = ["10.0.2.0/24"]
availability_zones   = ["us-east-1a"]
enable_nat_gateway   = true

################################################################################
# Security Configuration
################################################################################

# Replace with your IP for SSH access (e.g., "203.0.113.0/32")
ssh_allowed_cidrs = ["0.0.0.0/0"]

################################################################################
# EC2 Configuration
################################################################################

ami_id                = "ami-020cba7c55df1f615"
bastion_instance_type = "t3.micro"
private_instance_type = "t3.micro"
bastion_volume_size   = 8
private_volume_size   = 10

create_bastion             = true
create_private_instance    = true
enable_detailed_monitoring = false

################################################################################
# Key Pair Configuration
################################################################################

save_private_key_locally = true
