FROM drupal:11-apache

LABEL maintainer="Olayenikan Michael"
LABEL description="Drupal HA local infrastructure"

RUN a2enmod rewrite headers

COPY --chmod=0644 php.ini /usr/local/etc/php/conf.d/ha.ini

COPY --chmod=0644 healthz.php /opt/drupal/web/healthz.php

EXPOSE 80
