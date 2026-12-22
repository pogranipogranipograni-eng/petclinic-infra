# Platform repo (`petclinic-infra`) — directory layout

Planned structure for the **infrastructure / DevOps** repository (separate repo; Petclinic application in fork `spring-petclinic-microservices`).

## Directory tree

```text
petclinic-infra/
├── README.md
├── docs/
│   ├── architecture.md          # diagram: test / staging / prod, Jenkins, ELK, AWS
│   ├── runbook.md               # ≥5 symptoms (diploma §14)
│   └── cost-and-destroy.md      # budget, terraform destroy
│
├── terraform/
│   ├── bootstrap/               # S3 + DynamoDB (state) — one-time manual / separate apply
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── modules/
│   │   ├── vpc/
│   │   ├── eks/
│   │   ├── rds/
│   │   ├── ecr/                 # optional, if TF creates ECR repos
│   │   ├── iam/                 # OIDC GitHub, CI/deploy roles
│   │   └── s3/                  # Fluent Bit logs / artifacts
│   ├── environments/
│   │   ├── prod/                # sole AWS prod (EKS + RDS + VPC)
│   │   │   ├── backend.tf
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   ├── outputs.tf       # cluster_name, rds endpoint
│   │   │   └── terraform.tfvars.example
│   │   └── proxmox/             # optional: VM test/staging/jenkins/elk
│   │       ├── main.tf
│   │       └── ...
│   └── .tflint.hcl
│
├── ansible/
│   ├── proxmox/
│   │   ├── ansible.cfg
│   │   ├── inventories/
│   │   │   ├── hosts.yml        # jenkins, elk, k3s-test, k3s-staging
│   │   │   └── group_vars/
│   │   ├── roles/
│   │   │   ├── k3s/
│   │   │   ├── elk/
│   │   │   ├── jenkins/
│   │   │   └── common/
│   │   └── playbooks/
│   │       ├── site-tools.yml
│   │       ├── site-k3s-test.yml
│   │       ├── site-k3s-staging.yml
│   │       └── site-k3s-prod.yml
│   └── aws/
│       ├── ansible.cfg
│       ├── inventories/
│       │   └── aws/
│       │       └── hosts.yml
│       ├── roles/
│       └── playbooks/
│           └── site-mysql-ec2.yml
│
├── helm/
│   ├── petclinic/
│   │   ├── Chart.yaml
│   │   ├── values.yaml
│   │   ├── values-test.yaml
│   │   ├── values-staging.yaml
│   │   └── values-prod-aws.yaml
│   ├── fluent-bit/
│   └── kube-prometheus-stack/
│       ├── values.yaml
│       └── values-prod-aws.yaml
│
├── monitoring/
│   ├── grafana/dashboards/
│   └── prometheus/rules/
│
├── jenkins/
│   ├── Jenkinsfile
│   ├── Jenkinsfile.infra
│   ├── Jenkinsfile.deploy
│   └── vars/
│       └── common.groovy
│
├── scripts/
│   ├── bootstrap-aws-state.sh
│   ├── kubeconfig-merge.sh
│   └── post-deploy-smoke.sh
│
├── .github/workflows/
│   ├── terraform-ci.yml
│   └── deploy-prod-oidc.yml
│
└── .gitignore
```

## Environment mapping

| Environment | Terraform | Ansible | Helm values |
|-------------|-----------|---------|-------------|
| test | proxmox VM (opt.) | `site-k3s-test.yml` | `values-test.yaml` |
| staging | proxmox VM (opt.) | `site-k3s-staging.yml` | `values-staging.yaml` |
| prod | `terraform/environments/prod/` | bastion (opt.) | `values-prod-aws.yaml` |

## Logical modules

| Module | In this repo |
|--------|--------------|
| Application (Java, images) | **no** — separate application repo |
|