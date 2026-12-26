# ADR 0004: Use Ansible Vault for platform secrets in Ansible

- **Status:** Accepted
- **Date:** 2026-12-26

## Context

Ansible configures Jenkins (JCasC admin password) and will hold more lab secrets. Plain-text passwords in `roles/*/defaults/main.yml` are easy to commit by mistake and are weak for the diploma narrative (“secrets not in git”).

We need **secrets at rest in the repo** for Ansible-managed values, without running another production-grade service on the homelab stack.

**Ansible Vault** (file encryption with a vault passphrase) is not the same product as **HashiCorp Vault** (central secrets server often used with Terraform providers). Proxmox API tokens for Terraform stay outside Ansible (e.g. `TF_VAR_*`, gitignored local files).

## Decision

We will store Ansible-managed secrets in **Ansible Vault**:

1. **Per-environment vault vars** — e.g. `ansible/proxmox/group_vars/tools_vault.yml` for the `tools` stack (Jenkins password first).
2. **Vault passphrase outside git** — local `ansible/.vault-password` (gitignored) and Jenkins credential / env for automation when needed.
3. **`ansible.cfg`** — `vault_password_file` pointing at that path when the file exists, or explicit `--vault-password-file` in `just` recipes.
4. **Roles** — no long-lived secrets in `defaults/main.yml`; consume variables from group/host vars (decrypted at playbook runtime).
5. **Not in scope for this ADR** — HashiCorp Vault as a shared store for Terraform + Ansible + runtime; revisit only if secrets management becomes a dedicated platform goal.

Encryption is **symmetric** (AES-256, key derived from the vault passphrase via PBKDF2). Security depends on a **strong vault passphrase** kept only off-repo.

## Consequences

### Positive

- Encrypted YAML can be committed; reviewers see structure, not plaintext secrets
- Native Ansible workflow (`ansible-vault edit`, `ansible-playbook` with vault password file)
- No extra VM/service compared to HashiCorp Vault on a small homelab

### Negative / trade-offs

- Vault passphrase must be shared securely with anyone running playbooks (and CI)
- Terraform / Jenkins job secrets remain separate unless we add another ADR
- Symmetric vault password — compromise of passphrase exposes all vault files using it

### Follow-up

- [ ] Create `group_vars/tools_vault.yml`, remove Jenkins admin password from role defaults
- [ ] Add `.vault-password` to `.gitignore` and document setup in `ansible/README.md`
- [ ] Wire `ansible.cfg` / `just tools` to use `vault_password_file`