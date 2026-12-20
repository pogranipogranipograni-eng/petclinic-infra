variable "environment" {
  description = "Logical env name (test, staging, prod). Used in naming/tags later."
  type        = string

  validation {
    condition     = contains(["test", "staging", "prod"], var.environment)
    error_message = "environment must be test, staging, or prod."
  }
}

variable "proxmox_endpoint" {
  description = "Proxmox API URL, e.g. https://pve.lab:8006/"
  type        = string
}

variable "proxmox_api_token" {
  description = "API token: USER@realm!TOKENID=SECRET. Prefer TF_VAR_proxmox_api_token, not committed tfvars."
  type        = string
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Skip TLS verify (homelab/self-signed only)."
  type        = bool
  default     = false
}
