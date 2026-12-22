resource "proxmox_virtual_environment_vm" "k3s" {
  name      = "k3s-${var.environment}"
  node_name = var.proxmox_node
  vm_id     = var.vm_id

  clone {
    vm_id = var.template_vm_id
    full  = true
  }

  cpu {
    cores = var.vm_cpu_cores
  }

  memory {
    dedicated = var.vm_memory_mb
  }

  agent {
    enabled = var.vm_agent_enabled
  }

  network_device {
    bridge = var.network_bridge
  }
}
