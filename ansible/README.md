# Ansible

Run commands from this directory (`ansible/`), next to the `justfile`.

```bash
cd ansible
just tools
```

`just tools` configures hosts in the `tools` group (Jenkins).  
`just ssh` opens SSH to the Jenkins VM using the IP from inventory.

## Jenkins

UI: **http://192.168.8.201:8080**

The address comes from `ansible_host` of the `jenkins` host in [`proxmox/inventories/hosts.yml`](./proxmox/inventories/hosts.yml). If the VM gets a different IP (DHCP), update that file and this link.
