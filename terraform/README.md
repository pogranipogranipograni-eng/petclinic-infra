# Terraform

## Proxmox API token

Do not put the token in git. Before you run `terraform init`, `plan`, or `apply`, set it in your shell.

The token ID is different on each Proxmox host. Use the pattern that matches the server in `env/common.tfvars`.

Host `192.168.8.20`:

```bash
export TF_VAR_proxmox_api_token='terraform@pve!terraform=3a388b21-1f70-4351-909b-105f5e20f604'
```

Host `192.168.8.21`:

```bash
export TF_VAR_proxmox_api_token='terraform@pve!provider=SECRET'
```

Replace `SECRET` with the token secret from that host. Terraform reads `TF_VAR_proxmox_api_token` as the variable `proxmox_api_token`.

The k3s stack lives in `terraform/proxmox/stacks/k3s/`.  
Each environment has its own state file under `state/`. Do not commit state files.

From `terraform/`, use Just to init the right state and run Terraform:

```bash
cd terraform
just plan test
just apply test
```

Same for `staging` and `prod`. Export `TF_VAR_proxmox_api_token` before these commands.
