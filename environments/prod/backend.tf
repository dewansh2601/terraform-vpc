################################################################################
# Prod Environment - Backend Configuration (Template)
################################################################################

# Uncomment and configure for remote state storage
# terraform {
#   backend "s3" {
#     bucket         = "your-terraform-state-bucket"
#     key            = "prod/terraform.tfstate"
#     region         = "us-east-1"
#     encrypt        = true
#     dynamodb_table = "terraform-state-lock"
#   }
# }

# For local development, use local backend (default)
# No configuration needed - Terraform uses local state by default
