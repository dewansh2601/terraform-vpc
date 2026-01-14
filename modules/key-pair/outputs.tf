################################################################################
# Key Pair Module Outputs
################################################################################

output "key_pair_name" {
  description = "Name of the created key pair"
  value       = aws_key_pair.this.key_name
}

output "key_pair_id" {
  description = "ID of the created key pair"
  value       = aws_key_pair.this.id
}

output "private_key_pem" {
  description = "Private key in PEM format"
  value       = tls_private_key.this.private_key_pem
  sensitive   = true
}

output "public_key_openssh" {
  description = "Public key in OpenSSH format"
  value       = tls_private_key.this.public_key_openssh
}

output "private_key_file_path" {
  description = "Path to the saved private key file"
  value       = var.save_private_key_locally ? local_file.private_key[0].filename : null
}
