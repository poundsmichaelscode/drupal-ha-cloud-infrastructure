# Drupal HA Cloud Infrastructure

## Author

Olayenikan Michael

Bincom Academy - DevOps and Infrastructure

## Overview

A production-inspired multi-tier Drupal infrastructure
implemented using a fully local cloud simulation environment.

## Technology Stack

- Terraform
- Ansible
- Docker and Docker Compose
- Kubernetes and Kind
- Drupal and PHP
- MySQL
- Nginx
- Prometheus and Grafana
- GitHub Actions
- Bash and Python

## Objectives

- Infrastructure as Code
- Configuration management
- Application containerization
- Load balancing
- Application high availability
- Container orchestration
- Continuous integration
- Monitoring and alerting
- Backup and disaster recovery

## Local Architecture

Nginx distributes incoming requests between two Drupal
application instances connected to a shared MySQL database.

## Cost

No paid cloud infrastructure is required.

## Limitations

This project simulates high availability on a single
physical host. It is not a genuine multi-AZ deployment.

## Status

Under active development.

<!-- drupal-checkpoint-evidence:start -->
## Verified local deployment — 11 December 2026

Drupal 11.4.14 was installed successfully using PHP, MySQL 8.4 and Nginx on Docker Compose. The initial application health check returned HTTP 500 because the health endpoint was copied with mode `0600`. Explicit `COPY --chmod=0644` and an image rebuild resolved the failure. MySQL connectivity, Apache read access, Nginx configuration and the HTTP health endpoint were verified. The authenticated Drupal administration interface and installed homepage were also observed.

![Installed Drupal homepage](screenshots/02-installation-success.png)

![Successful container recovery and health checks](screenshots/06-container-recovery.png)

See [deployment evidence](docs/deployment-evidence.md) for all eight screenshots, including the failure and recovery evidence.

**Checkpoint:** Initial deployment, application failover, Terraform and Ansible deployment are verified. Kubernetes, monitoring, CI/CD and backup restoration remain outstanding. All deployment activity is local; no paid cloud resources were provisioned.
<!-- drupal-checkpoint-evidence:end -->

## High Availability Validation

Verified on 12 December 2026.

- Two healthy Drupal replicas.
- 50/50 round-robin request distribution.
- Matching shared configuration checksums.
- Failover and recovery demonstrated for both replicas.
- Automated HA test suite passed.

One failed or unexpected probe was recorded during
each 15-probe failover observation.

See [HA test results](docs/high-availability.md) and
[infrastructure architecture](docs/architecture/overview.md).

Run the automated validation:

    bash scripts/test-ha.sh

## Terraform Infrastructure

The infrastructure networking layer is defined using
Terraform and reusable Docker networking modules.

Terraform manages edge, application and database
networks. Docker Compose consumes these networks
as external resources.

See [Terraform documentation](docs/terraform.md)
for provisioning and integration instructions.

## Ansible Automation

Infrastructure deployment is automated through
reusable Ansible roles covering preflight checks,
Terraform provisioning, Docker deployment and
application health validation.

Verified results:

- 24 successful tasks.
- Zero failed tasks.
- Zero changes on repeated deployment.
- All application containers healthy.

See [Ansible documentation](docs/ansible.md).

Deploy the infrastructure:

    source scripts/activate.sh
    ansible-playbook ansible/playbooks/deploy.yml
