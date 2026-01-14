################################################################################
# Key Pair Module - Production Ready
################################################################################

resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_key_pair" "this" {
  key_name   = "${var.project}-${var.environment}-key"
  public_key = tls_private_key.this.public_key_openssh

  tags = merge(var.common_tags, {
    Name = "${var.project}-${var.environment}-key"
  })

  lifecycle {
    prevent_destroy = true
  }
}

resource "local_file" "private_key" {
  count           = var.save_private_key_locally ? 1 : 0
  content         = tls_private_key.this.private_key_pem
  filename        = "${var.key_output_path}/${var.project}-${var.environment}.pem"
  file_permission = "0600"

  lifecycle {
    prevent_destroy = true
  }
}
