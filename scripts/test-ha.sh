#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

BASE_URL="${BASE_URL:-http://localhost:8088}"
STOPPED=""

compose() {
    docker compose --profile ha "$@"
}

cleanup() {
    if [ -n "$STOPPED" ]; then
        echo "Restoring $STOPPED..."
        compose start "$STOPPED" || true
    fi
}

trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

instance() {
    curl -fsS --max-time 10 "$BASE_URL/healthz.php" |
        jq -er '
            select(
                .status == "healthy" and
                .database == "connected"
            ) | .instance
        '
}

wait_healthy() {
    local service="$1"
    local id
    local attempt

    id="$(compose ps -q "$service")"

    for attempt in $(seq 1 60); do
        if [ -n "$id" ] &&
           [ "$(docker inspect \
             --format '{{.State.Health.Status}}' \
             "$id")" = "healthy" ]; then
            return 0
        fi

        sleep 2
    done

    echo "FAIL: $service did not become healthy"
    return 1
}

check_website() {
    local status

    status="$(curl -sS --max-time 20 \
        -o /dev/null \
        -w '%{http_code}' "$BASE_URL/")"

    if [ "$status" != "200" ]; then
        echo "FAIL: Website returned HTTP $status"
        return 1
    fi

    echo "PASS: Drupal website returned HTTP 200"
}

test_balancing() {
    local first=0
    local second=0
    local result

    echo "===== LOAD BALANCING TEST ====="

    for i in $(seq 1 20); do
        result="$(instance)"

        echo "Request $i: $result"

        case "$result" in
            drupal-1) first=$((first + 1)) ;;
            drupal-2) second=$((second + 1)) ;;
            *)
                echo "FAIL: Unexpected backend"
                return 1
                ;;
        esac
    done

    echo "Drupal 1: $first requests"
    echo "Drupal 2: $second requests"

    if [ "$first" -eq 0 ] ||
       [ "$second" -eq 0 ]; then
        echo "FAIL: Both replicas must receive traffic"
        return 1
    fi

    echo "PASS: Both application replicas serve traffic"
}

test_failover() {
    local failed="$1"
    local survivor="$2"
    local result
    local attempt
    local failures=0
    local successes=0

    echo "===== FAILOVER: $failed ====="

    STOPPED="$failed"
    compose stop "$failed"

    for attempt in $(seq 1 15); do
        if result="$(instance 2>/dev/null)" &&
           [ "$result" = "$survivor" ]; then
            successes=$((successes + 1))
        else
            failures=$((failures + 1))
        fi

        sleep 1
    done

    echo "Successful requests: $successes"
    echo "Failed or unexpected requests: $failures"

    for i in $(seq 1 5); do
        result="$(instance)"

        if [ "$result" != "$survivor" ]; then
            echo "FAIL: Expected $survivor"
            return 1
        fi
    done

    check_website

    echo "PASS: $survivor serves traffic during outage"

    compose start "$failed"
    wait_healthy "$failed"
    STOPPED=""

    echo "PASS: $failed restored"
}

echo "Drupal High Availability Validation"
date -u

wait_healthy drupal-1
wait_healthy drupal-2

check_website
test_balancing

test_failover drupal-1 drupal-2
test_failover drupal-2 drupal-1

sleep 12

test_balancing
check_website

compose ps

echo "===== ALL HA TESTS PASSED ====="
