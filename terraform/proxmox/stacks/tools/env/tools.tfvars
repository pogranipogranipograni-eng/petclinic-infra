# Jenkins VM on the tools Proxmox host.
# Change the endpoint if Jenkins should live on the other server.
proxmox_endpoint = "https://192.168.8.20:8006/"
proxmox_insecure = true

proxmox_node     = "pve"
template_vm_id   = 9001
network_bridge   = "vmbr0"
datastore_id     = "local-lvm"
vm_agent_enabled = false

vm_autostart_on_host_boot = true
vm_powered_on             = true

vm_id        = 100
vm_name      = "jenkins"
vm_cpu_cores = 2
vm_memory_mb = 4096
vm_disk_gb   = 40

# Lab: public key only — move to TF_VAR_ssh_public_key later.
ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICXtQJiEXot6mxjBzqlWYGKLWZUAqbiVJZ0BBODiNehP konradbartczak@onet.pl"
