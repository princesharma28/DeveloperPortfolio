# Q1 — Linux evidence to collect

Run these commands in a real Linux terminal (for example, a university Linux lab machine). WSL is not installed on the current Windows computer, so its hardware details cannot be represented as Linux output.

```bash
lscpu
free -h
lsblk -o NAME,SIZE,ROTA,TYPE,MOUNTPOINT
uname -a
cat /etc/os-release
```

Use the actual output to complete `system_profile.md`. Then capture the four required outputs in one file:

```bash
{
  echo '=== ls -la ~ ==='; ls -la ~
  echo '=== ps aux | head -10 ==='; ps aux | head -10
  echo '=== df -h ==='; df -h
  echo '=== free -h ==='; free -h
} > Linux/commands_output.txt
```

Do not submit the `PENDING` markers as completed evidence.
