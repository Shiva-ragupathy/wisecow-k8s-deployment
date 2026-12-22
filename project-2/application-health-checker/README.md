# Application Health Checker

## Objective
Check application availability using HTTP status codes and report whether each application is UP or DOWN.

## Requirements
- Ubuntu/Linux
- Bash
- curl

## Execution
./application-health-checker.sh https://example.com

## Multiple URL Checks
./application-health-checker.sh https://example.com https://google.com

## Status Logic
- HTTP 2xx: UP
- Other HTTP responses or connection failures: DOWN

## Logging
Results are displayed in the terminal and appended to health-checker.log.

## Testing Results
- https://example.com returned HTTP 200 (UP).
- http://127.0.0.1:9999 returned HTTP 000 (DOWN).

## Environment
Ubuntu 24.04.5 LTS running inside a Docker container.
