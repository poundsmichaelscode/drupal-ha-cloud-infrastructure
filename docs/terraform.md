# Terraform Infrastructure Provisioning

## Overview

Terraform manages the local Docker networking layer
using the kreuzwerker/docker provider.

## Infrastructure Resources

| Network | Driver | Internal |
|---|---|---|
| drupal-ha-tf-edge | bridge | false |
| drupal-ha-tf-application | bridge | true |
| drupal-ha-tf-database | bridge | true |

## Module Architecture

A reusable networking module provisions each network
using a for_each expression.

## Deployment

    terraform -chdir=terraform init
    terraform -chdir=terraform validate
    terraform -chdir=terraform plan
    terraform -chdir=terraform apply

## State Management

Terraform state is stored locally and excluded from
version control.

The provider dependency lock file is committed.

## Integration

Docker Compose consumes Terraform-managed networks
as external networks.

Application containers and persistent volumes remain
managed by Docker Compose.

## Limitations

Docker networks simulate cloud network segmentation.
They are not actual AWS VPCs or availability zones.

## Safety

Do not destroy Terraform-managed networks while
application containers are attached.
