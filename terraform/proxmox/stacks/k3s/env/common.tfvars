# Shared for all k3s envs on the same Proxmox cluster.
proxmox_endpoint = "https://192.168.8.21:8006/"
proxmox_insecure = true

# Secret: do not commit. Use:
#   export TF_VAR_proxmox_api_token='user@pam!terraform=…'
# or a local terraform.tfvars (gitignored).
