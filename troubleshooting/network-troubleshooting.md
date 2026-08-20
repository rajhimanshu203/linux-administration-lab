# Linux Network Troubleshooting

Flow:
`Interface → IP → Route → DNS → Firewall → Remote connectivity → Application`

Useful commands:
```bash
ip addr
ip route
getent hosts example.com
ping -c 4 <host>
traceroute <host>
ss -lntup
nc -vz <host> <port>
```

Ask: Does the interface have an address? Is a route present? Does DNS resolve? Is the port listening? Is a firewall blocking traffic?
