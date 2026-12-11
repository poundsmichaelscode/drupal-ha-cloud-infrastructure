# Infrastructure Troubleshooting

## Incident 001: Drupal Health Check Failure

### Symptoms

- Drupal container reported unhealthy.
- Health endpoint returned HTTP 500.
- Nginx could not start because its dependency was unhealthy.

### Root Cause

The healthz.php file was copied into the Docker image
with restrictive 0600 permissions and root ownership.

The Apache application user could not read the file.

### Diagnostic Findings

- Apache configuration validation passed.
- PHP and PDO MySQL extensions were available.
- MySQL database connectivity succeeded.
- Database environment variables were configured.
- Application logs reported permission denied.

### Corrective Action

Configure Dockerfile COPY instructions with explicit
0644 permissions for application configuration and
health endpoint files.

Rebuild the application image and recreate the
Drupal container without deleting persistent volumes.

### Preventive Measures

- Define explicit file permissions in Dockerfiles.
- Validate file accessibility using the application user.
- Maintain automated application health checks.
- Inspect service logs before modifying infrastructure.
- Apply least-privilege security principles.

### Resolution Status

Resolved and verified on 11 December 2026. The rebuilt image used mode 0644; Apache read access, database connectivity, service health and Nginx HTTP 200 were confirmed. See [deployment evidence](deployment-evidence.md).
