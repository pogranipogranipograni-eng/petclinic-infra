# ADR 0005: AWS prod — EKS and MySQL on EC2 with EBS

- **Status:** Proposed
- **Date:** 2025-12-15
- **Supersedes:** (none; replaces informal plan to use RDS)

## Context

Production workloads run on **AWS EKS** with a limited credit budget. Petclinic business services require **MySQL** (`customers`, `vets`, `visits`). Options considered:

- **RDS MySQL** — less ops, higher managed cost, good diploma story
- **MySQL as Pod on EKS** — simple but weak for “prod DB” narrative
- **MySQL on EC2 + EBS** — self-managed, often cheaper, more ops responsibility

## Decision

For **AWS prod**:

- Compute: **EKS** for microservices
- Database: **self-managed MySQL on EC2** with persistent **EBS** volume
- **Not** RDS for the primary prod DB in this project
- Security: MySQL listens in private VPC; **TCP 3306** allowed only from EKS worker security group
- Schema: prefer **three databases** on one instance (per upstream `db/mysql/` scripts)
- Provisioning: Terraform module `mysql-ec2/`; optional Ansible role `mysql/` for install and users

Homelab **test/staging** may use MySQL inside k3s (Helm/StatefulSet) — out of scope for this ADR except JDBC URLs in Helm values.

## Consequences

### Positive

- Aligns with upstream MySQL scripts and drivers
- Cost control; clear Terraform resources (EC2, EBS, SG)
- Good diploma topic: backups (EBS snapshots, dump to S3), patching responsibility

### Negative / trade-offs

- We own patching, backup, and failure recovery (document in runbook)
- `terraform destroy` must account for **orphan EBS** if `delete_on_termination` is false

### Follow-up

- [ ] Implement `terraform/modules/mysql-ec2/`
- [ ] `outputs`: private hostname/IP for Helm `values-prod-aws.yaml`
- [ ] `docs/runbook.md`: DB unreachable, disk full, restore from snapshot