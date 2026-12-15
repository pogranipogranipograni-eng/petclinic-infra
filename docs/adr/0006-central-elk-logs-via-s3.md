# ADR 0006: Central ELK on homelab; logs from all clusters via S3

- **Status:** Proposed
- **Date:** 2025-12-15

## Context

Diploma requires centralized logging (Kibana). Clusters run on homelab k3s (test, staging) and AWS EKS (prod). Homelab can reach AWS outbound; exposing ELK ingestion directly from EKS to home IP is brittle.

## Decision

- Run **Elasticsearch + Kibana + Logstash** on a **dedicated Proxmox VM** (32 GB host)
- Deploy **Fluent Bit** (Helm) on **each** Kubernetes cluster
- Fluent Bit ships logs to **S3** with **prefix per environment** (e.g. `logs/test/`, `logs/prod/`)
- Logstash on homelab **reads from S3** and indexes into Elasticsearch
- **Per-environment views** in Kibana via field `environment` or index/prefix filters

**Metrics and alerting** for prod (diploma §9) are **not** covered by this ADR — see separate stack on EKS (`kube-prometheus-stack`).

## Consequences

### Positive

- One Kibana for all environments
- No inbound firewall holes from AWS to homelab for log ingestion

### Negative / trade-offs

- S3 storage cost and pipeline latency (acceptable for diploma)
- Must enforce consistent `environment` labeling in Fluent Bit config

### Follow-up

- [ ] Helm wrapper `helm/fluent-bit/` with env-specific values
- [ ] IAM policy for EKS and Jenkins/homelab consumers of S3 bucket