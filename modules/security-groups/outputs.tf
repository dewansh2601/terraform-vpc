################################################################################
# Security Groups Module Outputs
################################################################################

output "bastion_security_group_id" {
  description = "The ID of the bastion security group"
  value       = aws_security_group.bastion.id
}

output "bastion_security_group_name" {
  description = "The name of the bastion security group"
  value       = aws_security_group.bastion.name
}

output "private_ec2_security_group_id" {
  description = "The ID of the private EC2 security group"
  value       = aws_security_group.private_ec2.id
}

output "private_ec2_security_group_name" {
  description = "The name of the private EC2 security group"
  value       = aws_security_group.private_ec2.name
}
