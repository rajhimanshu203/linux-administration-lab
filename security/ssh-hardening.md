# SSH Hardening

Check service and effective configuration:
```bash
systemctl status sshd
sshd -T
```

Recommended practices:
- Prefer SSH key-based authentication.
- Disable direct root login where appropriate.
- Use least-privilege accounts and sudo.
- Keep OpenSSH and the OS patched.
- Review authentication logs.

Example settings to evaluate in `/etc/ssh/sshd_config`:
```text
PermitRootLogin no
PubkeyAuthentication yes
```

Validate before restart:
```bash
sshd -t
systemctl restart sshd
```

> Never change remote SSH settings without a tested recovery path.
