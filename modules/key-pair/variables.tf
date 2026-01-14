################################################################################
# Key Pair Module Variables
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

variable "save_private_key_locally" {
  description = "Whether to save the private key to a local file"
  type        = bool
  default     = true
}

variable "key_output_path" {
  description = "Path where the private key file will be saved"
  type        = string
  default     = "."
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
