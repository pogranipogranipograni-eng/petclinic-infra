# ADR 0002: Record architecture decisions

- **Status:** Proposed
- **Date:** 2025-12-15

## Context

The diploma project uses homelab (Proxmox), AWS, two git repos, and more than one environment.

## Decision

We write **Architecture Decision Records (ADR)** in `docs/adr/` in **`petclinic-infra`**.

- One numbered Markdown file per decision (e.g. `0003-…md`)
- A list of all ADRs in `docs/adr/README.md`
- Language: **English** (same as other platform docs)
- `architecture-decisions.md` stays **short**; full reasoning lives in the ADR files

## Consequences

### Positive

- Easy to answer questions like “why MySQL on EC2, not RDS?”
- When something changes, we add a **new** ADR instead of rewriting everything

### Follow-up

- [ ] When a decision changes, add a new ADR (do not rewrite old Accepted ADRs except small fixes)