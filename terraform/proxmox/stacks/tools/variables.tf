variable "proxmox_endpoint" {
  description = "Proxmox API URL, e.g. https://pve.lab:8006/"
  type        = string
}

variable "proxmox_api_token" {
  description = "API token: USER@realm!TOKENID=SECRET. Prefer TF_VAR_proxmox_api_token, not committed tfvars."
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  description = "SSH public key for cloud-init (authorized_keys). Set TF_VAR_ssh_public_key or -var; do not commit private keys."
  type        = string
}

variable "vm_cloud_init_user" {
  description = "Linux user cloud-init creates; must match ansible_user in Ansible inventory."
  type        = string
  default     = "ubuntu"
}

variable "proxmox_insecure" {
  description = "Skip TLS verify (homelab/self-signed only)."
  type        = bool
  default     = false
}

variable "proxmox_node" {
  description = "Proxmox node name that hosts the template and the new VM."
  type        = string
}

variable "template_vm_id" {
  description = "VMID of the Debian template to clone."
  type        = number
}

variable "network_bridge" {
  description = "Proxmox bridge for the VM NIC, e.g. vmbr0."
  type        = string
}

variable "datastore_id" {
  description = "Datastore for the VM disk, e.g. local-lvm."
  type        = string
}

variable "vm_id" {
  description = "VMID of the Jenkins VM. Must be unique on the Proxmox host."
  type        = number
}

variable "vm_name" {
  description = "Jenkins VM name on Proxmox."
  type        = string
}

variable "vm_cpu_cores" {
  description = "Number of CPU cores for the Jenkins VM."
  type        = number
}

variable "vm_memory_mb" {
  description = "Dedicated RAM for the Jenkins VM in megabytes."
  type        = number
}

variable "vm_disk_gb" {
  description = "Boot disk size in gigabytes. Must be >= template disk size."
  type        = number
}

variable "vm_agent_enabled" {
  description = "Enable QEMU guest agent. Set true only if the template has the agent installed and running."
  type        = bool
  default     = false
}

variable "vm_autostart_on_host_boot" {
  description = "Start this VM automatically when the Proxmox node boots (GUI: Start at boot)."
  type        = bool
  default     = true
}

variable "vm_powered_on" {
  description = "Keep the VM running; terraform apply starts it if it is stopped."
  type        = bool
  default     = true
}
