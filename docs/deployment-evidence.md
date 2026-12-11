# Local Drupal deployment evidence

**Date:** 11 December 2026  
**Project:** Drupal HA Cloud Infrastructure  
**Environment:** Local Docker Compose on macOS (Intel), no public cloud resources.

## Verification summary

The supplied screenshots and terminal logs show a successful initial Drupal deployment, including recovery from a health-check failure. They do not establish two-replica availability or automated installation.

| Check | Observed result |
|---|---|
| Drupal image build | Successful |
| MySQL connectivity | Successful |
| PHP health endpoint | HTTP 200 after permission fix |
| Nginx configuration | Syntax test passed |
| Initial three services | Healthy in supplied terminal output |
| Drupal installation | Successful; homepage and administration interface visible |
| Second replica / failover | Pending |

## Incident 001 — Permission denied

The original `healthz.php` was root-owned with mode `0600`. Apache could not read it and returned HTTP 500. Nginx startup was blocked by the unhealthy dependency. The Dockerfile was updated with `COPY --chmod=0644` for PHP configuration and the health endpoint, the image was rebuilt, and the Drupal container was recreated. The application user read test passed and the health endpoint reported a connected database. Nginx subsequently started and returned HTTP 200.

## Screenshot evidence

Browser tab strips have been cropped to avoid exposing unrelated browsing context; terminal screenshots are unchanged. These are user-provided runtime captures, not generated illustrations.

### 1. Drupal site configuration form before entering account details.

![Drupal site configuration form before entering account details.](../screenshots/01-site-configuration.png)

### 2. Installed Drupal homepage with the successful installation banner and project site name.

![Installed Drupal homepage with the successful installation banner and project site name.](../screenshots/02-installation-success.png)

### 3. Installed Drupal homepage and introductory content.

![Installed Drupal homepage and introductory content.](../screenshots/03-homepage-content.png)

### 4. Additional homepage view with administration navigation.

![Additional homepage view with administration navigation.](../screenshots/04-homepage-navigation.png)

### 5. Authenticated Drupal content blocks administration page.

![Authenticated Drupal content blocks administration page.](../screenshots/05-content-administration.png)

### 6. Rebuilt image, successful permission test, healthy services and Nginx HTTP 200.

![Rebuilt image, successful permission test, healthy services and Nginx HTTP 200.](../screenshots/06-container-recovery.png)

### 7. Troubleshooting documentation and pre-fix unhealthy container output.

![Troubleshooting documentation and pre-fix unhealthy container output.](../screenshots/07-troubleshooting-record.png)

### 8. Original Apache/PHP permission-denied errors and HTTP 500 responses.

![Original Apache/PHP permission-denied errors and HTTP 500 responses.](../screenshots/08-permission-error-logs.png)

## Resume checklist

1. Confirm the installed homepage and `make status` after returning to the project.
2. Verify the shared `sites/default/settings.php` is readable by the application user without printing its contents.
3. Activate the second Drupal replica using the existing `ha` profile.
4. Verify both replicas serve the actual installed Drupal homepage and the health endpoint.
5. Test failover in each direction, restore both replicas, capture evidence, then commit.
6. Continue with Terraform-managed networking, Ansible, monitoring, Kubernetes, CI/CD, security and recovery tests.

The single MacBook, MySQL database and Nginx proxy remain single points of failure. No genuine multi-AZ availability is claimed.
