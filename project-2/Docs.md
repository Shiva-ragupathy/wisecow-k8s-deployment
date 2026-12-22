
# Problem Statement 2 – Linux Automation Projects

## 1. Overview

This project contains two Linux automation solutions developed using Bash scripting as part of the AccuKnox DevOps Engineer Trainee assessment.

### Projects Included

1. System Health Monitoring Script
2. Application Health Checker

Both projects were implemented and tested in an Ubuntu Linux environment running inside Docker.

## 2. Development Environment

| Component | Details |
|---|---|
| Operating System | Ubuntu 24.04.5 LTS |
| Environment | Docker Container |
| Container Name | project2-ubuntu |
| Scripting Language | Bash |
| Container Platform | Docker Desktop |
| Version Control | Git and GitHub |

**Note:** System resource readings represent the Ubuntu container environment, not the Windows host.

## 3. Repository Structure

```text
project-2/
│
├── README.md
│
├── system-health-monitor/
│   ├── system-health-monitor.sh
│   ├── health-monitor.log
│   ├── README.md
│   └── screenshots/
│       ├── health monitor out.png
│       └── monitoring.png
│
└── application-health-checker/
    ├── application-health-checker.sh
    ├── health-checker.log
    ├── README.md
    └── screenshots/
        └── application-health-checker-up.png
```

---

# Project 1: System Health Monitoring Script

## 4. Objective

Develop a Bash script to monitor essential Linux system resources and generate alerts when configured usage thresholds are exceeded.

The script helps administrators monitor system health and identify potential resource utilization issues.

## 5. Features

The script monitors:

| Metric | Description |
|---|---|
| CPU Usage | Measures CPU utilization using `/proc/stat` |
| Memory Usage | Checks memory utilization using `free` |
| Disk Usage | Monitors root filesystem usage using `df` |
| Process Count | Counts running processes using `ps` |

### Default Thresholds

| Metric | Threshold |
|---|---:|
| CPU Usage | 80% |
| Memory Usage | 80% |
| Disk Usage | 80% |
| Running Processes | 200 |

Thresholds can be customized through environment variables:

- `CPU_THRESHOLD`
- `MEMORY_THRESHOLD`
- `DISK_THRESHOLD`
- `PROCESS_THRESHOLD`

## 6. Requirements

- Ubuntu/Linux
- Bash
- procps
- awk
- Standard Linux utilities

## 7. Execution Steps

Navigate to the project directory:

```bash
cd project-2/system-health-monitor
```

Make the script executable:

```bash
chmod +x system-health-monitor.sh
```

Execute:

```bash
./system-health-monitor.sh
```

## 8. Alert Testing

To test the alert mechanism, execute:

```bash
CPU_THRESHOLD=0 MEMORY_THRESHOLD=0 DISK_THRESHOLD=0 PROCESS_THRESHOLD=0 ./system-health-monitor.sh
```

This intentionally sets thresholds to zero to trigger warning messages.

## 9. Logging

Monitoring results are stored in:

```text
health-monitor.log
```

View logs:

```bash
cat health-monitor.log
```

## 10. Validation

Run Bash syntax validation:

```bash
bash -n system-health-monitor.sh
```

**Test Results:**

- Script executed successfully.
- CPU utilization was monitored.
- Memory utilization was monitored.
- Disk utilization was monitored.
- Running processes were counted.
- Alert conditions were tested successfully.
- Monitoring output was recorded in the log file.

### Screenshots

Refer to:

`system-health-monitor/screenshots/`

---

# Project 2: Application Health Checker

## 11. Objective

Develop a Bash script to monitor the availability of web applications and HTTP services.

The script sends HTTP requests to configured URLs, evaluates HTTP response codes, identifies application availability, and records the results in a log file.

## 12. Features

- Accepts application URLs as input.
- Sends HTTP requests using `curl`.
- Uses connection and request timeouts.
- Checks HTTP response status codes.
- Reports application status as UP or DOWN.
- Records results in a log file.
- Returns a nonzero exit status when a health check fails.

## 13. Requirements

- Ubuntu/Linux
- Bash
- curl

## 14. Health Check Logic

| HTTP Response | Application Status |
|---|---|
| HTTP 2xx | UP |
| Other HTTP status codes | DOWN |
| Connection failure / HTTP 000 | DOWN |

Timeout configuration:

- Connection timeout: 5 seconds
- Maximum request duration: 10 seconds

## 15. Execution Steps

Navigate to the project directory:

```bash
cd project-2/application-health-checker
```

Make the script executable:

```bash
chmod +x application-health-checker.sh
```

Execute the script against a reachable endpoint:

```bash
./application-health-checker.sh https://example.com
```

Expected output:

```text
UP - https://example.com (HTTP 200)
```

## 16. Failure Testing

Test an unavailable local service:

```bash
./application-health-checker.sh http://127.0.0.1:9999
```

Expected output:

```text
DOWN - http://127.0.0.1:9999 (HTTP 000)
```

The script returns a nonzero exit status when a health check fails.

## 17. Logging

Health check results are stored in:

```text
health-checker.log
```

View logs:

```bash
cat health-checker.log
```

## 18. Validation

Run Bash syntax validation:

```bash
bash -n application-health-checker.sh
```

**Test Results:**

| Test Scenario | Target | Result |
|---|---|---|
| Successful health check | https://example.com | UP – HTTP 200 |
| Failed health check | http://127.0.0.1:9999 | DOWN – HTTP 000 |

### Screenshots

Refer to:

`application-health-checker/screenshots/`

---

# 19. Overall Skills Demonstrated

Through these two projects, the following technical skills were demonstrated:

- Linux system administration
- Bash scripting and automation
- CPU, memory, and disk monitoring
- Process monitoring
- Environment variable configuration
- Threshold-based alerting
- HTTP request handling using curl
- Application availability monitoring
- HTTP status code handling
- Error handling and exit codes
- Log file management
- Bash syntax validation
- Docker-based Linux testing
- Git and GitHub version control

# 20. Conclusion

Both Linux automation projects were implemented and tested successfully in an Ubuntu Docker environment.

The System Health Monitoring Script demonstrates Linux resource monitoring and threshold-based alerting.

The Application Health Checker demonstrates automated HTTP availability monitoring, response validation, failure detection, and logging.

These projects demonstrate practical Linux administration, Bash automation, monitoring, and troubleshooting skills relevant to DevOps engineering.
```

## Add it to GitHub

From PowerShell:

```powershell
cd C:\Users\91819\wisecow-project
```

Create or open the file:

```powershell
notepad .\project-2\README.md
```

Paste the Markdown, save, and close Notepad.

Then:

```powershell
git add project-2/README.md
git commit -m "Add combined Problem Statement 2 documentation"
git push origin main
```

Verify it here:

[View Project 2 documentation on GitHub](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment/blob/main/project-2/README.md)

**Demonstration tip:** During your assessment, show the system monitor's normal output and alert test first, then demonstrate the application checker with both the successful URL and unavailable local URL.


# Screenshot Evidence – Problem Statement 2

The following screenshots demonstrate the execution and testing of both Linux automation projects.

## 1. System Health Monitoring Script

**Project:** [System Health Monitoring](./system-health-monitor/)

### 1.1 System Health Monitoring Output

The screenshot demonstrates Linux resource monitoring, including CPU, memory, disk utilization, and process count.

![System Health Monitoring Output](./system-health-monitor/screenshots/health%20monitor%20out.png)

### 1.2 Monitoring and Alert Testing

The screenshot demonstrates the monitoring script's output and threshold-based alert functionality.

![System Monitoring and Alerts](./system-health-monitor/screenshots/monitoring.png)

## 2. Application Health Checker

**Project:** [Application Health Checker](./application-health-checker/)

### 2.1 Successful Application Health Check

The screenshot demonstrates a successful HTTP health check against the test endpoint, returning HTTP 200 (UP).

![Application Health Checker - UP](./application-health-checker/screenshots/application-health-checker-up.png)

### 2.2 Failure Test

The application failure scenario can also be demonstrated by running:

```bash
./application-health-checker.sh http://127.0.0.1:9999
```

Expected result:

```text
DOWN - http://127.0.0.1:9999 (HTTP 000)
```

## 3. GitHub Repository Evidence

- [Main Repository – Wisecow Kubernetes Deployment](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment)
- [Problem Statement 2 – Linux Automation Projects](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment/tree/main/project-2)
- [System Health Monitoring Script](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment/tree/main/project-2/system-health-monitor)
- [Application Health Checker](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment/tree/main/project-2/application-health-checker)
- [Screenshot Evidence Commit](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment/commit/3ff71b92ea1db9914559a1913abb08a072aa48e0)
