resource "proxmox_virtual_environment_vm" "jenkins" {
  name      = var.vm_name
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

  disk {
    datastore_id = var.datastore_id
    interface    = "scsi0"
    size         = var.vm_disk_gb
  }

  agent {
    enabled = var.vm_agent_enabled
  }

  network_device {
    bridge = var.network_bridge
  }

  initialization {
    user_account {
      username = var.vm_cloud_init_user
      keys     = [trimspace(var.ssh_public_key)]
    }

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  on_boot = var.vm_autostart_on_host_boot
  started = var.vm_powered_on
}
