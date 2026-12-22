# `petclinic-infra`

Infrastructure automation for the Petclinic diploma (Terraform, Ansible, Helm, Jenkins).  
Application: **`spring-petclinic-microservices`**.

| Path | Contents |
|------|----------|
| [architecture-decisions.md](./architecture-decisions.md) | Short architecture summary |
| [platform-repo-layout.md](./platform-repo-layout.md) | Planned repo directory tree |
| [docs/adr/](./docs/adr/README.md) | ADR template + [0001 GitHub Flow](./docs/adr/0001-git-flow-dev-and-main.md) |

## Ocena projektu dyplomowego (kurs-2026)

Źródło: dokument nadrzędny DevOps (`kurs-2026/`). **Nie ma** skali 1–5 ani osobnych „200 pkt obowiązkowych + 200 opcjonalnych”.

**Wzór:** `wynik % = (ocena jakości według tabeli §6) × (liczba spełnionych §3.2 / 14)`.

| Próg | Wynik końcowy |
|------|----------------|
| **Dyplom** (obrona) | **≥ 80%** |
| **Centrum Kariery** | **≥ 90%** + **≥ 34/42** zestawów zadań domowych (w terminie) + frekwencja **≥ 60%** (stacjonarne) |

| Element | Na co wpływa |
|--------|----------------|
| Każde niespełnione **obowiązkowe** §3.2 (jest **14** sztuk) | **−1/14** mnożnika ≈ **−7,1 punktu procentowego** wyniku przy tej samej ocenie jakości (np. przy max. jakości: **13/14 → ~92,9%**, **12/14 → ~85,7%**, **11/14 → ~78,6%**) |
| **Kryteria §6** (jakość) | Składnik przed mnożnikiem — do **100%**; wagi poniżej |
| **§3.3 dodatki** | Nie liczą się do **14/14**; **bonus** głównie w **Zakres i złożoność (15%)** |

### Kryteria jakości (§6) — wagi

| Kryterium | Waga |
|-----------|------|
| Zakres i złożoność | **15%** |
| IaC i konfiguracja (Terraform, Ansible) | **15%** |
| CI/CD | **15%** |
| Kontenery i Kubernetes | **15%** |
| Obserwowalność (metryki, alerty, logi) | **10%** |
| Bezpieczeństwo | **10%** |
| Jakość kodu infrastruktury | **10%** |
| Dokumentacja | **5%** |
| Obrona (demo + pytania) | **5%** |

### Obowiązkowe wymagania (§3.2)

| # | Zagadnienie | Jeśli brak (przy tej samej jakości §6) | Głównie oceniane w kryterium |
|---|-------------|----------------------------------------|------------------------------|
| 1 | Aplikacja (fork, ≥2 usługi, `docker compose up`) | −**1/14** (~7,1%) | Zakres (**15%**) |
| 2 | Kontenery (multi-stage Dockerfile, non-root, Trivy) | −**1/14** (~7,1%) | Kontenery i K8s (**15%**) |
| 3 | CI (lint → testy → build → skan → push; tag = SHA) | −**1/14** (~7,1%) | CI/CD (**15%**) |
| 4 | CD (`main` → prod; rollback udokumentowany) | −**1/14** (~7,1%) | CI/CD (**15%**) |
| 5 | Terraform (VPC, EKS/EC2, RDS, S3; moduły; S3 backend + lock; lint w CI) | −**1/14** (~7,1%) | IaC (**15%**) |
| 6 | Ansible (≥1 rola; `ansible-lint`) | −**1/14** (~7,1%) | IaC (**15%**) |
| 7 | Kubernetes / Helm (≥2 repliki, sondy, limity, Ingress TLS, CM/Secret) | −**1/14** (~7,1%) | Kontenery i K8s (**15%**) |
| 8 | Sekrety (SSM/Secrets Manager/CI) + **OIDC** + IAM least privilege | −**1/14** (~7,1%) | Bezpieczeństwo (**10%**) |
| 9 | Monitoring (Prometheus + Grafana; ≥3 alerty → Slack/Telegram) | −**1/14** (~7,1%) | Obserwowalność (**10%**) |
| 10 | Logi centralne (Loki/ELK; zapytanie na obronie) | −**1/14** (~7,1%) | Obserwowalność (**10%**) |
| 11 | Powiadomienia z potoku (sukces **i** porażka build/deploy) | −**1/14** (~7,1%) | CI/CD (**15%**) |
| 12 | Skrypt Bash/Python (`shellcheck` / `ruff`) | −**1/14** (~7,1%) | Jakość kodu (**10%**) |
| 13 | Budżet AWS + szacunek kosztu + sprzątanie w README | −**1/14** (~7,1%) | Dokumentacja (**5%**) + bezpieczeństwo |
| 14 | README: diagram, od zera, potok, runbook (≥5 scenariuszy); bez sekretów w Git | −**1/14** (~7,1%) | Dokumentacja (**5%**) |

### Dodatkowo punktowane (§3.3 — nieobowiązkowe)

Wpływ: **bonus** w **Zakres i złożoność (15%)** (i ogólna ocena jakości); **nie** zastępują braków z §3.2.

- Staging **i** produkcja (osobne środowiska)
- **HPA** (autoskalowanie)
- Wdrożenia **blue-green** / **canary**
- Testy **integracyjne** lub **wydajnościowe** w potoku
- `terraform apply` z CI z **ręczną akceptacją**
- **SLO** i **error budget** na dashboardzie
- **Backup** bazy + **odtworzenie** pokazane na obronie

**Oddanie przed obroną:** repo z tagiem **`v1.0`** + nagranie demonstracji (plan B).