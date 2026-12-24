#!/usr/bin/env bash
# Starts the local Toolshop, reloads the demo data, and waits until it is ready.
set -euo pipefail
cd "$(dirname "$0")"

# Retries a command every 5 seconds, for up to about 5 minutes.
wait_for() {
    label="$1"
    shift
    echo "Waiting for $label..."
    for _ in $(seq 1 60); do
        "$@" >/dev/null 2>&1 && return 0
        sleep 5
    done
    echo "Timed out waiting for $label"
    exit 1
}

# First run: create random database passwords and rebuild the database to use them.
if [ ! -f .env ]; then
    echo "Creating shop/.env with new passwords"
    (umask 077 && printf 'DB_ROOT_PASSWORD=%s\nDB_PASSWORD=%s\n' "$(openssl rand -hex 16)" "$(openssl rand -hex 16)" > .env)
    docker compose down -v
fi

docker compose up -d
wait_for "database and demo data" docker compose exec -T laravel-api php artisan migrate:fresh --seed --force
wait_for "the API" curl -fsS http://127.0.0.1:8091/products
wait_for "the website" curl -fsS http://127.0.0.1:4200
echo "Toolshop is ready"
