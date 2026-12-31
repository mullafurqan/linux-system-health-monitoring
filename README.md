
# Linux System Health Monitoring

A simple Bash scripting project that monitors Linux system health by checking CPU usage, memory usage, disk space, and running processes.

## Project Overview

This project helps Linux administrators monitor system resources and identify high resource utilization.

The script checks predefined thresholds and generates alerts whenever resource usage exceeds the configured limits. It also stores monitoring results and alerts in a log file.

## Features

- CPU usage monitoring
- Memory usage monitoring
- Disk space monitoring
- Running process monitoring
- Automatic threshold-based alerts
- Timestamped log file
- Console output and log storage

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Linux Commands

## Monitoring Thresholds

| Resource | Threshold |
|---|---:|
| CPU Usage | 80% |
| Memory Usage | 80% |
| Disk Usage | 80% |
| Running Processes | 200 |

## Linux Commands Used

| Command | Purpose |
|---|---|
| `top` | Monitor CPU usage |
| `free` | Check memory usage |
| `df` | Check disk space |
| `ps` | List running processes |
| `grep` | Search for specific information |
| `awk` | Extract and calculate values |
| `tee` | Display and save logs |
| `touch` | Create a log file |
| `date` | Generate timestamps |

## Project Structure

```text
linux-system-health-monitoring/
│
├── system_health.sh
├── system_health.log
└── README.md
```

## How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/mullafurqan/linux-system-health-monitoring.git
```

### 2. Navigate to the Project

```bash
cd linux-system-health-monitoring
```

### 3. Give Execution Permission

```bash
chmod +x system_health.sh
```

### 4. Execute the Script

```bash
./system_health.sh
```

## View Monitoring Logs

To view the saved monitoring results:

```bash
cat ~/system_health.log
```

To monitor logs continuously:

```bash
tail -f ~/system_health.log
```

## Sample Output

```text
======================================
       SYSTEM HEALTH MONITOR
======================================

CPU Usage: 12%
Memory Usage: 38%
Disk Usage: 1%
Running Processes: 31

======================================
Monitoring Completed!
======================================
```

## Alert Example

```text
ALERT: High CPU Usage!
ALERT: High Memory Usage!
ALERT: High Disk Usage!
ALERT: High Process Count!
```

## Future Improvements

- Schedule automatic monitoring using Cron Jobs.
- Send email notifications for critical alerts.
- Monitor multiple disk partitions.
- Add continuous monitoring.

## Learning Outcomes

- Understanding Linux system monitoring.
- Learning Bash scripting.
- Working with Linux commands.
- Using conditional statements.
- Automating system administration tasks.
- Understanding logging and alerting.

## Author

**Furqan Mulla**

GitHub: https://github.com/mullafurqan

---

If you find this project useful, feel free to ⭐ the repository!
