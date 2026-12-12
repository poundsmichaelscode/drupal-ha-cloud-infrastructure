# Ansible Configuration Management

## Overview

Ansible automates local infrastructure provisioning,
application deployment and health validation.

## Roles

| Role | Responsibility |
|---|---|
| preflight | Validate dependencies and environment |
| terraform | Initialize, plan and provision networks |
| deployment | Build and deploy application containers |
| validation | Verify infrastructure and application health |

## Installation

    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r ansible/requirements.txt

## Automated Deployment

Run from the repository root:

    export ANSIBLE_CONFIG="$PWD/ansible/ansible.cfg"
    ansible-playbook ansible/playbooks/deploy.yml

## Rebuild Application Image

    ansible-playbook ansible/playbooks/deploy.yml \
      -e rebuild_image=true

## Idempotency

Terraform changes are applied only when required.

Docker Compose converges the running services without
unconditionally recreating containers.

## Fresh Installation

For an uninitialized Drupal site, run:

    ansible-playbook ansible/playbooks/deploy.yml \
      -e require_installed_site=false

Complete Drupal installation before enabling normal
website validation.

## Safety

Existing persistent volumes are preserved.

Credentials and backup files must not be committed.

## Limitations

This playbook automates deployment on an existing
Docker-capable local host. It does not yet automate
Docker Desktop installation or the Drupal site installer.

## Verified Deployment Results

Validation date: 12 December 2026.

| Metric | First Run | Subsequent Run |
|---|---:|---:|
| Successful tasks | 24 | 24 |
| Changed | 1 | 0 |
| Failed | 0 | 0 |
| Unreachable | 0 | 0 |
| Skipped | 2 | 2 |

Terraform reported no infrastructure drift.

All four Docker services were healthy following
deployment. Drupal and MySQL connectivity were
successfully verified.

Repeated deployment demonstrated idempotency
for the existing infrastructure.
