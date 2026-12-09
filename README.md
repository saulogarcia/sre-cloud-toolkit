# sre-cloud-toolkit

Production-inspired, sanitized **Cloud, SRE & DevSecOps** templates for **Google Cloud Platform (GCP)**, **Terraform**, **Linux hardening**, **Docker**, and **CI/CD security**.

Built as a lean, reusable reference for spinning up secure, cost-efficient infrastructure without boilerplate bloat.

---

## Repository Structure

| Area | Path | What It Solves |
| --- | --- | --- |
| **GCP + Terraform** | [`terraform/gcp-cloud-run-secure`](./terraform/gcp-cloud-run-secure) | Serverless Cloud Run deployment with dedicated VPC, Cloud NAT (dynamic port allocation to prevent SNAT exhaustion), and least-privilege IAM. |
| **Linux Hardening** | [`linux-hardening`](./linux-hardening) | Baseline SSH hardening, `fail2ban` active defense, and kernel TCP/IP tuning (`sysctl`). |
| **Docker** | [`docker`](./docker) | Multi-stage, minimal, non-root `Dockerfile` template + `.dockerignore`. |
| **CI/CD Security** | [`.github/workflows/security-scan.yml`](./.github/workflows/security-scan.yml) | Automated shift-left scanning for Terraform (`Checkov`) and container images (`Trivy`). |

---

## Security & Usage Notes

- All files use **placeholders** (`YOUR_GCP_PROJECT_ID`, `example.com`) — never commit real secrets, state files, or client IPs.
- Review variables and firewall/IAM rules before applying to production environments.
- Designed to stay minimal: every file here is meant to be copied and adapted directly into real projects.

## License

MIT — see [LICENSE](./LICENSE).
