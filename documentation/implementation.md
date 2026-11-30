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

## 5. Next Steps
- Install Prometheus.
- Configure Prometheus to collect Node Exporter metrics.
- Install Grafana for dashboard visualization.
- Create Bash monitoring scripts.
- Configure automated tasks.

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
