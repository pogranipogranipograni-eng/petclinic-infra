# ADR 0003: Two repositories — application and platform

- **Status:** Proposed
- **Date:** 2025-12-15

## Context

Application code lives in our **GitHub fork** of Spring Petclinic microservices. Infrastructure (Terraform, Ansible, Helm, Jenkins) has a different lifecycle and reviewers.

## Decision

Use **two** git repositories:

1. **Application fork** — `spring-petclinic-microservices` (build, Dockerfiles)
2. **`petclinic-infra`** — infrastructure, deploy, observability plumbing, docs/ADR

Link them via **container images** (ECR tags from git SHA) and documented Helm values — not git submodules for app code.

## Consequences

### Positive

- Clear separation for diploma narrative and access control
- Platform changes do not clutter application history

### Negative / trade-offs

- Two repos to clone and keep in sync on image tags

### Follow-up

- [ ] Document ECR repository names and Jenkins credentials in platform README when implemented