################################################################################
# EC2 Module Variables
################################################################################

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
}

variable "public_subnet_id" {
  description = "ID of the public subnet for bastion host"
  type        = string
}

variable "private_subnet_id" {
  description = "ID of the private subnet for private instances"
  type        = string
}

variable "bastion_security_group_id" {
  description = "Security group ID for bastion host"
  type        = string
}

variable "private_security_group_id" {
  description = "Security group ID for private instances"
  type        = string
}

################################################################################
# Instance Configuration
################################################################################

variable "bastion_instance_type" {
  description = "Instance type for bastion host"
  type        = string
  default     = "t3.micro"
}

variable "private_instance_type" {
  description = "Instance type for private instances"
  type        = string
  default     = "t3.micro"
}

variable "bastion_volume_size" {
  description = "Root volume size for bastion host (GB)"
  type        = number
  default     = 8

  validation {
    condition     = var.bastion_volume_size >= 8
    error_message = "Volume size must be at least 8 GB."
  }
}

variable "private_volume_size" {
  description = "Root volume size for private instances (GB)"
  type        = number
  default     = 10

  validation {
    condition     = var.private_volume_size >= 8
    error_message = "Volume size must be at least 8 GB."
  }
}

variable "volume_type" {
  description = "EBS volume type"
  type        = string
  default     = "gp3"

  validation {
    condition     = contains(["gp2", "gp3", "io1", "io2"], var.volume_type)
    error_message = "Volume type must be one of: gp2, gp3, io1, io2."
  }
}

################################################################################
# Feature Flags
################################################################################

variable "create_bastion" {
  description = "Whether to create a bastion host"
  type        = bool
  default     = true
}

variable "create_private_instance" {
  description = "Whether to create a private instance"
  type        = bool
  default     = true
}

variable "enable_detailed_monitoring" {
  description = "Enable detailed CloudWatch monitoring"
  type        = bool
  default     = false
}

################################################################################
# Common Variables
################################################################################

variable "project" {
  description = "Project name for resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
