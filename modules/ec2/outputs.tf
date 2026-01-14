################################################################################
# EC2 Module Outputs
################################################################################

output "bastion_instance_id" {
  description = "Instance ID of the bastion host"
  value       = var.create_bastion ? aws_instance.bastion[0].id : null
}

output "bastion_public_ip" {
  description = "Public IP address of the bastion host"
  value       = var.create_bastion ? aws_instance.bastion[0].public_ip : null
}

output "bastion_private_ip" {
  description = "Private IP address of the bastion host"
  value       = var.create_bastion ? aws_instance.bastion[0].private_ip : null
}

output "private_instance_id" {
  description = "Instance ID of the private instance"
  value       = var.create_private_instance ? aws_instance.private[0].id : null
}

output "private_instance_private_ip" {
  description = "Private IP address of the private instance"
  value       = var.create_private_instance ? aws_instance.private[0].private_ip : null
}
