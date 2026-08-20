# firewalld Fundamentals

```bash
systemctl status firewalld
firewall-cmd --get-active-zones
firewall-cmd --list-all
ss -lntup
```

Open a service:
```bash
firewall-cmd --permanent --add-service=http
firewall-cmd --reload
```

Open a port:
```bash
firewall-cmd --permanent --add-port=8080/tcp
firewall-cmd --reload
```

Troubleshoot connectivity in this order: application → listening socket → local firewall → SELinux → routing → remote controls.
