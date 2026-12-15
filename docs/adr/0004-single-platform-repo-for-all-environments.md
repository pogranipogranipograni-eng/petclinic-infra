# ADR 0004: Single platform repo for test, staging, and prod

- **Status:** Proposed
- **Date:** 2025-12-15

## Context

We have three runtime environments (k3s test, k3s staging, AWS EKS prod). Separate git repos per environment would duplicate Terraform modules, Helm charts, and Ansible roles.

## Decision

**One** `petclinic-infra` repo. Environment differences are expressed by:

- Terraform: `environments/prod/`, `environments/proxmox/` (optional)
- Ansible: playbooks and `group_vars` per host group
- Helm: `values-test.yaml`, `values-staging.yaml`, `values-prod-aws.yaml`
- Label or field `environment=test|staging|prod` for logs and metrics

We do **not** create separate platform git repositories per environment.

## Consequences

### Positive

- One source of truth; less configuration drift
- Matches common industry practice for platform teams

### Negative / trade-offs

- Prod and non-prod changes share review process unless branch protections differ

### Follow-up

- [ ] Jenkins parameter `ENV` or separate pipeline stages per cluster