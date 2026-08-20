# SELinux Fundamentals

```bash
getenforce
sestatus
ausearch -m AVC -ts recent
ls -Z /path/to/file
restorecon -Rv /path/to/path
```

Troubleshooting approach:
1. Confirm the service/application failure.
2. Check service and application logs.
3. Check SELinux mode.
4. Look for AVC denials.
5. Validate file contexts and permissions.
6. Correct the context/configuration instead of permanently disabling SELinux.
