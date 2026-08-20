# Linux Performance Troubleshooting

Start with CPU, memory, disk I/O and network.

## CPU
```bash
uptime
top
ps -eo pid,ppid,%cpu,%mem,cmd --sort=-%cpu | head
```

## Memory
```bash
free -h
vmstat 1 5
```

## Disk
```bash
df -h
df -i
iostat -xz 1 5
```

## Network
```bash
ip -s link
ss -s
```

Method: establish the symptom and time window → identify the affected resource → compare with baseline → inspect processes/logs/recent changes → remediate safely → validate → document root cause.
