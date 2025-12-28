.PHONY: up
up: services
	docker compose up -d --remove-orphans
	@echo "\033[44m\n"
	@echo "  View site at: http://localhost/  "
	@echo "\033[0m\n"

.PHONY: down
down:
	docker compose down

.PHONY: init
init: compose.override.yaml
	mkdir -p var/log/

.PHONY: services
services: init
	docker compose pull
	docker compose build --pull

.PHONY: install
install: vendor

.PHONY: assets
assets: node_modules
	docker compose --profile tools run --rm node npm run build

.PHONY: watch-assets
watch-assets: node_modules
	docker compose --profile tools run --rm node npm run watch

.PHONY: code-tests
code-tests: vendor
	docker compose run --rm php bin/console lint:container --env=dev
	docker compose run --rm php bin/console lint:container --env=test
	docker compose run --rm php bin/console lint:container --env=prod

.PHONY: security-check
security-check:
	docker run --rm -v $(shell pwd):/var/www/html -w /var/www/html northern/local-php-security-checker:1 local-php-security-checker

.PHONY: tests
tests: code-tests security-check

compose.override.yaml:
	cp compose.dev.yaml compose.override.yaml
	sed -i.bak "s/UID: 1000/UID: `id -u`/g" compose.override.yaml
	sed -i.bak "s/GID: 1000/GID: `id -g`/g" compose.override.yaml
	rm compose.override.yaml.bak

node_modules: package.json package-lock.json
	docker compose --profile tools run --rm node npm install --cache /tmp/.npm

vendor: composer.json composer.lock
	docker compose run --rm php composer validate || true
	docker compose run --rm php composer install
