# Ansible

Run commands from this directory (`ansible/`), next to the `justfile`.

```bash
cd ansible
just tools
```

`just tools` configures hosts in the `tools` group (Jenkins).  
`just ssh` opens SSH to the Jenkins VM using the IP from inventory.

## Jenkins

IP, SSH and Ansible: only [`proxmox/inventories/hosts.yml`](./proxmox/inventories/hosts.yml) (`ansible_host` on host `jenkins`). UI: `http://<ansible_host>:8080` (e.g. `http://192.168.8.201:8080` while that IP is in inventory).

Jenkins login: `jenkins_admin_user` from role defaults; password in vault (below). Job **`lab-from-git`** runs [`jenkins/Jenkinsfile`](../jenkins/Jenkinsfile) from Git (`jenkins_git_*` in role defaults). Push `Jenkinsfile` to `main` before Build; private repo needs `jenkins_git_credentials_id`.

## Ansible Vault

- **Secrets (in git, encrypted):** [`proxmox/inventories/group_vars/tools/tools_vault.yml`](./proxmox/inventories/group_vars/tools/tools_vault.yml) — e.g. `jenkins_admin_password`.
- **Vault passphrase (not in git):** `ansible/.vault-password` — unlocks that file. `proxmox/ansible.cfg` points here; `just tools` needs no extra flags.

**First time or new machine:** put the passphrase in `ansible/.vault-password` (`chmod 600`). Keep the canonical copy in a password manager (KeePass, etc.); CI/Jenkins gets the same value as a credential, not from git.

**View / edit** (from `ansible/`): `just tools-vault-view`, `just tools-vault-edit`
