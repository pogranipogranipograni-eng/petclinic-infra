# ADR 0001: GitHub Flow for `petclinic-infra`

- **Status:** Proposed
- **Date:** 2025-12-15

## Context

**`petclinic-infra`** is the working repository for **infrastructure automation** of the Petclinic diploma project (application code lives in a separate fork). Day-to-day work here covers tooling and pipelines such as **Terraform**, **Ansible**, **AWS**, **Kubernetes** (k3s homelab and EKS), **Jenkins**, Helm, observability plumbing, and related automation assets—not the Java microservices themselves.

Infrastructure does **not** need versioned release branches like an application: there is no separate “test infrastructure” stack on other machines that would require its own long-lived git branch. **Runtime environments** (test, staging, prod) are **deployment targets** configured in this repo (Helm values, Terraform env dirs, inventories) and driven by **CI/CD**, not parallel git lines per environment.

We need a branching model that fits automation: **pull requests**, required checks, and controlled promotion to prod—without **Git Flow** ceremony (`develop`, `release/*`, `hotfix/*`).

## Decision

We use **[GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow)** in **`petclinic-infra`**:

| Branch | Purpose |
|--------|---------|
| **`main`** | Single long-lived branch; always deployable after CI; default branch on the remote |
| **`feature/*`** (or topic branches) | Short-lived work; merged via **PR into `main`** |

We do **not** use a long-lived **`dev`** branch or full **Git Flow** here.

**Workflow**

1. Branch from **`main`**, open a **PR → `main`**, run CI (e.g. Terraform plan, lint).
2. Merge when CI is green. Solo project: I merge my own PRs.
3. Jenkins deploys from **`main`**:

| Environment | Typical trigger |
|-------------|-------------------|
| **test** (k3s homelab) | After merge to `main`, or on demand |
| **staging** (k3s) | Auto or manual from the same `main` commit |
| **prod** (EKS) | Manual approval (delivery, not auto-deploy) |

PR CI checks code only; clusters change from **`main`** via Jenkins. The application repo may use another model.

### Commit message convention

Start with `type: short description` (lowercase, no period).

| Type | Use for |
|------|---------|
| **`docs`** | Markdown, ADRs, README, layout, runbook |
| **`arch`** | `docs/architecture.md`, diagrams |
| **`terraform`** | `terraform/` |
| **`ansible`** | `ansible/` |
| **`helm`** | `helm/` |
| **`jenkins`** | `jenkins/` |
| **`ci`** | `.github/workflows/` |
| **`chore`** | `.gitignore`, scripts, tooling |

```text
docs: add platform repo directory layout
terraform: add proxmox Ubuntu VM module
helm: scaffold petclinic chart with test values
```

## Consequences

### Positive

- One branch (`main`), PR + CI before merge
- test / staging / prod = pipeline + config, not extra git branches

### Negative / trade-offs

- Bad changes can reach `main` if CI is weak or skipped
- Solo self-merge needs habit (PR + green checks)

### Follow-up

- [ ] Default branch **`main`** on remote
- [ ] Jenkins: CI on PR, deploy per environment from `main`