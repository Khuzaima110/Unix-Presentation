
# RockyWatch

## Project Overview

RockyWatch is a Linux-based system monitoring server built using Rocky Linux 10.

It monitors system resources and automates disk-space checks to help administrators identify potential performance and storage problems.

## Scenario

A small organization needs a reliable way to monitor its Linux server, detect resource problems, and restrict access to monitoring information.

RockyWatch provides a solution using open-source monitoring tools and Linux administration features.

## Technologies

- Rocky Linux 10
- Prometheus
- Node Exporter
- Bash scripting
- systemd
- cron
- Git and GitHub

## How It Works

- Node Exporter collects system metrics such as CPU, memory, and filesystem information.
- Prometheus collects and stores these metrics.
- A Bash script checks disk usage and generates reports.
- cron automatically runs the disk monitoring script every five minutes.
- systemd manages the monitoring services.

## Security and User Management

- Dedicated restricted accounts run Prometheus and Node Exporter.
- A separate monitoring user can access disk reports.
- Linux groups and file permissions control access.
- Monitoring services use systemd security restrictions.

## Main Objectives

- Monitor system resources.
- Manage Linux users and permissions.
- Manage background services.
- Improve system security.
- Automate monitoring tasks using Bash scripts and cron.

## Installation

See [INSTALL](INSTALL) for the complete installation instructions.

## Monitoring Interface

Prometheus is available locally at:

`http://127.0.0.1:9091`

Node Exporter metrics are available locally at:

`http://127.0.0.1:9100/metrics`
