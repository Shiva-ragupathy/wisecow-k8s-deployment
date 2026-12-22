# System Health Monitoring Script

## Objective
Monitor Linux system resource usage and alert when configured thresholds are exceeded.

## Metrics Monitored
- CPU usage
- Memory usage
- Disk usage
- Running process count

## Requirements
- Ubuntu/Linux
- Bash
- procps
- awk

## Default Thresholds
- CPU: 80%
- Memory: 80%
- Disk: 80%
- Processes: 200

## Execution
Run:
./system-health-monitor.sh

## Alert Testing
Set thresholds to zero to test warning messages:
CPU_THRESHOLD=0 MEMORY_THRESHOLD=0 DISK_THRESHOLD=0 PROCESS_THRESHOLD=0 ./system-health-monitor.sh

## Logging
Reports are displayed in the terminal and appended to health-monitor.log.

## Testing Results
Verified normal monitoring and warning alerts by temporarily setting thresholds to zero.

## Environment
Ubuntu 24.04.5 LTS running inside a Docker container.
