# Services and Logs

```bash
systemctl status <service>
systemctl restart <service>
systemctl enable <service>
systemctl --failed
journalctl -u <service>
journalctl -b
journalctl -xe
```

Troubleshooting flow:
`Symptom → Service status → Logs → Configuration → Dependencies → Network → Security controls`
