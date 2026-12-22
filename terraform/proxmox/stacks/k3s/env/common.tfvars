# Shared for all k3s envs on the same Proxmox cluster.
proxmox_endpoint = "https://192.168.8.21:8006/"
proxmox_insecure = true

proxmox_node     = "pve"
template_vm_id   = 9000
network_bridge   = "vmbr0"
vm_agent_enabled = false

# Secret: do not commit. Use:
#   export TF_VAR_proxmox_api_token='terraform@pve!provider=SECRET'
