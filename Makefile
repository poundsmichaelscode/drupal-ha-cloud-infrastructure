.PHONY: validate build up ha down status logs health

validate:
	docker compose --profile ha config --quiet

build:
	docker compose build drupal-1

up:
	docker compose up -d

ha:
	docker compose --profile ha up -d --no-build

down:
	docker compose --profile ha down

status:
	docker compose --profile ha ps

logs:
	docker compose --profile ha logs --tail=100

health:
	curl -fsS http://localhost:8088/healthz.php
	echo

