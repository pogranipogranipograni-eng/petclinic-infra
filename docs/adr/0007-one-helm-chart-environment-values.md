# ADR 0007: One Helm chart, per-environment values

- **Status:** Proposed
- **Date:** 2025-12-15

## Context

Application runs on **k3s** (homelab) and **EKS** (AWS). Ingress, storage classes, JDBC URLs, and resource limits differ per environment. Maintaining separate charts per env duplicates templates.

## Decision

- Single chart: `helm/petclinic/`
- Base defaults: `values.yaml`
- Overrides: `values-test.yaml`, `values-staging.yaml`, `values-prod-aws.yaml`
- Deploy command pattern: `helm upgrade --install -f values.yaml -f values-<env>.yaml --set image.tag=<git-sha>`
- **ECR** image repository + tag links platform deploy to application build

Same chart for **kube-prometheus-stack** prod overrides in `values-prod-aws.yaml` under `helm/kube-prometheus-stack/`.

## Consequences

### Positive

- Reduces “works on k3s but not EKS” template drift
- Clear mapping for diploma diagram: one package, three configurations

### Negative / trade-offs

- Values files must stay readable; avoid copying entire charts into env files

### Follow-up

- [ ] Scaffold chart with gateway, config, discovery, customers, vets, visits
- [ ] Document required keys per env (ingress host, mysql host, `environment` label)