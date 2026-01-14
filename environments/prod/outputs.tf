################################################################################
# Prod Environment - Outputs
################################################################################

################################################################################
# VPC Outputs
################################################################################

output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

################################################################################
# EC2 Outputs
################################################################################

output "bastion_public_ip" {
  description = "Public IP address of the bastion host"
  value       = module.ec2.bastion_public_ip
}

output "bastion_private_ip" {
  description = "Private IP address of the bastion host"
  value       = module.ec2.bastion_private_ip
}

output "private_instance_private_ip" {
  description = "Private IP address of the private instance"
  value       = module.ec2.private_instance_private_ip
}

################################################################################
# Key Pair Outputs
################################################################################

output "key_pair_name" {
  description = "Name of the created key pair"
  value       = module.key_pair.key_pair_name
}

output "private_key_file_path" {
  description = "Path to the saved private key file"
  value       = module.key_pair.private_key_file_path
}

################################################################################
# SSH Connection Info
################################################################################

output "ssh_connection_command" {
  description = "SSH command to connect to bastion host"
  value       = module.ec2.bastion_public_ip != null ? "ssh -i ${module.key_pair.private_key_file_path} ec2-user@${module.ec2.bastion_public_ip}" : null
}
