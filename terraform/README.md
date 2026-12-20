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

The k3s stack lives in `terraform/proxmox/stacks/k3s/`.  
Pass environment values with `-var-file=env/common.tfvars -var-file=env/test.tfvars` (or `staging` / `prod`).
