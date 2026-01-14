################################################################################
# Prod Environment - Main Configuration
################################################################################

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

################################################################################
# Local Variables
################################################################################

locals {
  common_tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
    CreatedAt   = timestamp()
  }
}

################################################################################
# VPC Module
################################################################################

module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway

  project     = var.project
  environment = var.environment
  common_tags = local.common_tags
}

################################################################################
# Security Groups Module
################################################################################

module "security_groups" {
  source = "../../modules/security-groups"

  vpc_id            = module.vpc.vpc_id
  ssh_allowed_cidrs = var.ssh_allowed_cidrs

  project     = var.project
  environment = var.environment
  common_tags = local.common_tags
}

################################################################################
# Key Pair Module
################################################################################

module "key_pair" {
  source = "../../modules/key-pair"

  save_private_key_locally = var.save_private_key_locally
  key_output_path          = path.module

  project     = var.project
  environment = var.environment
  common_tags = local.common_tags
}

################################################################################
# EC2 Module
################################################################################

module "ec2" {
  source = "../../modules/ec2"

  ami_id                    = var.ami_id
  key_name                  = module.key_pair.key_pair_name
  public_subnet_id          = module.vpc.public_subnet_ids[0]
  private_subnet_id         = module.vpc.private_subnet_ids[0]
  bastion_security_group_id = module.security_groups.bastion_security_group_id
  private_security_group_id = module.security_groups.private_ec2_security_group_id

  bastion_instance_type      = var.bastion_instance_type
  private_instance_type      = var.private_instance_type
  bastion_volume_size        = var.bastion_volume_size
  private_volume_size        = var.private_volume_size
  create_bastion             = var.create_bastion
  create_private_instance    = var.create_private_instance
  enable_detailed_monitoring = var.enable_detailed_monitoring

  project     = var.project
  environment = var.environment
  common_tags = local.common_tags
}
