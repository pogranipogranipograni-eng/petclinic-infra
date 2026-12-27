# Terraform

## Proxmox API token

Do not put the token in git. Before you run `terraform init`, `plan`, or `apply`, set it in your shell.

The token ID is different on each Proxmox host. Use the pattern that matches the server in `env/common.tfvars`.

Host `192.168.8.20`:

```bash
export TF_VAR_proxmox_api_token='terraform@pve!terraform=SECRET'
```

Host `192.168.8.21`:

```bash
export TF_VAR_proxmox_api_token='terraform@pve!provider=SECRET'
```

Replace `SECRET` with the token secret from that host. Terraform reads `TF_VAR_proxmox_api_token` as the variable `proxmox_api_token`.

## SSH / IP

Public key: `ssh_public_key` in `k3s/env/common.tfvars` and `tools/env/tools.tfvars` (cloud-init → `ubuntu`). Log in with the matching private key. Template needs cloud-init.

DHCP + `vm_agent_enabled = false` → no guest IP from Terraform; set `ansible_host` in Ansible by hand (or enable QEMU guest agent later).

The k3s stack lives in `terraform/proxmox/stacks/k3s/`.  
Each environment has its own state file under `state/`. Do not commit state files.

From `terraform/`, use Just to init the right state and run Terraform:

```bash
cd terraform
just plan test
just apply test
```

Same for `staging` and `prod`. Export `TF_VAR_proxmox_api_token` before these commands.
