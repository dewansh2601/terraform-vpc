################################################################################
# EC2 Module - Production Ready
################################################################################

################################################################################
# Bastion / Jump Host
################################################################################

resource "aws_instance" "bastion" {
  count = var.create_bastion ? 1 : 0

  ami                    = var.ami_id
  instance_type          = var.bastion_instance_type
  key_name               = var.key_name
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [var.bastion_security_group_id]

  root_block_device {
    volume_size           = var.bastion_volume_size
    volume_type           = var.volume_type
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"  # IMDSv2
    http_put_response_hop_limit = 1
  }

  monitoring = var.enable_detailed_monitoring

  tags = merge(var.common_tags, {
    Name = "${var.project}-${var.environment}-bastion"
    Role = "bastion"
  })

  volume_tags = merge(var.common_tags, {
    Name = "${var.project}-${var.environment}-bastion-root"
  })

  lifecycle {
    ignore_changes = [ami]
  }
}

################################################################################
# Private EC2 Instance
################################################################################

resource "aws_instance" "private" {
  count = var.create_private_instance ? 1 : 0

  ami                    = var.ami_id
  instance_type          = var.private_instance_type
  key_name               = var.key_name
  subnet_id              = var.private_subnet_id
  vpc_security_group_ids = [var.private_security_group_id]

  root_block_device {
    volume_size           = var.private_volume_size
    volume_type           = var.volume_type
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"  # IMDSv2
    http_put_response_hop_limit = 1
  }

  monitoring = var.enable_detailed_monitoring

  tags = merge(var.common_tags, {
    Name = "${var.project}-${var.environment}-private-ec2"
    Role = "application"
  })

  volume_tags = merge(var.common_tags, {
    Name = "${var.project}-${var.environment}-private-ec2-root"
  })

  lifecycle {
    ignore_changes = [ami]
  }
}
