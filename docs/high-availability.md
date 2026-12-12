# Application High Availability

## Validation Date

12 December 2026

## Architecture

Two independent Drupal application containers run behind
an Nginx load balancer.

Both replicas share a MySQL database and persistent
Drupal sites volume.

## Load Balancing Results

- Total requests: 20
- Drupal instance 1: 10 requests
- Drupal instance 2: 10 requests
- Distribution: 50/50

## Shared Configuration

SHA-256 checksums of the Drupal settings.php file
matched across both application containers.

## Failure Simulation

| Scenario | Successful probes | Failed or unexpected |
|---|---:|---:|
| Drupal instance 1 stopped | 14 | 1 |
| Drupal instance 2 stopped | 14 | 1 |

The surviving application replica served requests.
The Drupal homepage returned HTTP 200 during both
outage scenarios when checked after convergence.

## Recovery

Both stopped containers were successfully restored.

Post-recovery traffic distribution returned to 10
requests per instance.

All four infrastructure containers became healthy.

## Automated Testing

Run the following command:

    bash scripts/test-ha.sh

Result: ALL HA TESTS PASSED.

## Limitations

The architecture demonstrates application-tier failover.

It does not guarantee zero downtime. MySQL, Nginx,
shared storage and the physical host remain single
points of failure.

This is a local high-availability simulation, not
a genuine multi-availability-zone deployment.
