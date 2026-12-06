# Linux Fundamentals and Bash Scripting

A working repository for practicing Linux command-line basics, shell scripting, and Git workflows.

## Scripts

### `simple_audit.sh`
A lightweight Bash script that runs a basic system check and writes a formatted summary to a local report file (`system_report.txt`).

**What it checks:**
- Current user and timestamp (`whoami`, `date`)
- System uptime and load averages (`uptime`)
- Memory usage in human-readable units (`free -h`)
- Presence of the `/var/log` directory (`[ -d "/var/log" ]`)

**Usage:**
```bash
chmod +x simple_audit.sh
./simple_audit.sh
