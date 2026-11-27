# Pharmacy Stock Availability API — DevOps Assessment (Set A)

End-to-end containerized, tested, and observable deployment of the Pharmacy Stock Availability API with Infrastructure-as-Code, CI/CD, Kubernetes rollout protection, and incident recovery.

## Prerequisites
- Git, Bash (Git Bash / WSL2 / Linux)
- Python 3.10+ (verified on Python 3.11.9)
- Docker & Docker Compose (verified on Docker 29.7.2)
- Terraform CLI >= 1.5.0 (verified on Terraform 1.17.2)
- `kubectl` & `kind` (verified on `kubectl` v1.36.1, `kind` v0.33.0)

---

## 1. Linux Log Analysis & Git
Inspect `logs/access.log` (`ISO8601 HTTP_STATUS METHOD URL duration_ms=N`):
```bash
chmod +x scripts/analyze_logs.sh
./scripts/analyze_logs.sh logs/access.log