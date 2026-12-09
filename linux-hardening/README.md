# Linux Host & Network Hardening Baseline

Drop-in configuration templates for hardening Linux servers (Debian/Ubuntu) in cloud or bare-metal environments.

## Included Templates

| File | Target Path | Purpose |
| --- | --- | --- |
| [`sshd_hardening.conf`](./sshd_hardening.conf) | `/etc/ssh/sshd_config.d/99-hardening.conf` | Disables root login and password auth; enforces SSH key-based access. |
| [`fail2ban-jail.local`](./fail2ban-jail.local) | `/etc/fail2ban/jail.local` | Blocks brute-force SSH attempts automatically using systemd journald. |
| [`99-network-hardening.conf`](./99-network-hardening.conf) | `/etc/sysctl.d/99-network-hardening.conf` | Hardens TCP/IP stack (SYN cookies, reverse path filtering, port range tuning). |

## Safe Rollout Checklist

1. **Always test SSH changes** with `sudo sshd -t` and keep an active SSH session open before restarting `sshd`.
2. Apply sysctl settings with `sudo sysctl --system`.
3. Verify `fail2ban` status with `sudo fail2ban-client status sshd`.

## GCP Compute Engine Best Practice

On **Google Cloud**, treat host hardening as **defense in depth** rather than the only barrier:

- Prefer **private VMs** (no public IP or port `22` closed to `0.0.0.0/0`) and connect via **Identity-Aware Proxy (IAP)** (`gcloud compute ssh --tunnel-through-iap`) with **OS Login** enabled (IAM-managed SSH access).
- Apply these files automatically via **Cloud-Init / Startup Scripts**, **Ansible**, or baked images (**Packer**) instead of manual server edits.
- On multi-NIC VMs with asymmetric routing, set `rp_filter = 2` instead of `1`.
