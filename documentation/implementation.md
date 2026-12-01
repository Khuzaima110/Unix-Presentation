# Implementation Progress
## 1. Operating System
- Distribution: Rocky Linux 10.2
- Architecture: x86_64
- Kernel: 6.12.0-264.21.1.el10_3

## 2. Node Exporter
- Version: 1.13.1
- Installation location: /usr/local/bin/node_exporter
- Service: node_exporter.service
- Port: 9100
- Listening address: 127.0.0.1

## 3. Security
A dedicated system account named node_exporter
was created.
The service runs without interactive login
privileges and uses systemd security options.

## 4. Verification
Node Exporter was successfully started and
enabled using systemd.
Its metrics endpoint was tested using curl.

The following metrics were confirmed:
- CPU information
- Memory information
- Filesystem information

## 5. Implementation Status
The main monitoring system has been implemented.

Completed components:
- Node Exporter collects system metrics.
- Prometheus collects and stores monitoring data.
- Bash automation checks disk usage.
- Cron schedules automatic disk monitoring.
- Linux users, groups, and permissions restrict access.
- systemd manages both monitoring services.
- Grafana was considered but was not included in the final implementation.

## 6. Prometheus
- Version: 3.16.0
- Installation location: /usr/local/bin/prometheus
- Service: prometheus.service
- Web interface: 127.0.0.1:9091
- Configuration: /etc/prometheus/prometheus.yml
- Data directory: /var/lib/prometheus

A dedicated system account named prometheus
was created.

Prometheus runs as a systemd service and
starts automatically at boot.

## 7. Monitoring Verification
Both monitoring targets were successfully tested:

- Prometheus: UP
- Node Exporter: UP

Prometheus successfully collects CPU, memory,
and filesystem metrics from Node Exporter.

## 8. Disk Monitoring Automation
A Bash script named disk_check.sh was created.

Features:
- Checks filesystem disk usage using df.
- Uses an 80% warning threshold.
- Excludes temporary filesystems and ISO media.
- Displays OK or WARNING for each filesystem.
- Saves reports to /var/lib/rockywatch/reports/disk-usage.log.

## 9. Scheduled Execution
The script is scheduled using cron.

Schedule:
*/5 * * * *

The script runs automatically every five minutes.

The crond service is enabled and running.

## 10. User Management and Security
The following accounts are configured:

- khuzaima: Main administrator.
- monitor_viewer: Regular monitoring user.
- node_exporter: Restricted service account.
- prometheus: Restricted service account.

A group named rockywatch provides shared report access.

The monitoring report directory uses:
- Owner: root
- Group: rockywatch
- Directory permissions: 2770
- Report permissions: 640

The monitor_viewer account can read monitoring reports
without accessing the private project directory or
using administrator privileges.
