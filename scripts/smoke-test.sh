#!/usr/bin/env bash
# Usage: smoke-test.sh IMAGE   Runs it with a bind mount, as Home Assistant does.
set -euo pipefail
image=$1 name=evershelf-smoke base=http://127.0.0.1:8099
data=$(mktemp -d)
cleanup() {
  code=$?
  [ "$code" = 0 ] || docker logs "$name" 2>&1 | tail -n 50 || true
  docker rm -f "$name" >/dev/null 2>&1 || true
  docker run --rm --entrypoint sh -v "$data:/d" "$image" -c 'rm -rf /d/* /d/.[!.]*' || true
  rmdir "$data" || true
  exit "$code"
}
trap cleanup EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }
status() { curl -s -o /dev/null -w '%{http_code}' "$@" || true; }
wait_up() {
  for _ in $(seq 60); do [ "$(status "$base/")" = 200 ] && return; sleep 1; done
  fail "web page did not come up"
}
token() { docker exec "$name" sed -n 's/^API_TOKEN=//p' /var/www/html/data/.env; }
inventory="$base/api/index.php?action=inventory_list"

docker run -d --name "$name" -p 127.0.0.1:8099:80 -v "$data:/var/www/html/data" "$image" >/dev/null
wait_up
docker exec "$name" test -f /var/www/html/data/opened_shelf_life.json || fail "shelf-life data missing"

curl -s "$base/" | grep 'value="CZK"' >/dev/null || fail "CZK currency missing"
case $(status "$inventory") in 401|403) ;; *) fail "inventory is readable without a token" ;; esac
first=$(token); [ -n "$first" ] || fail "no API token was created"
[ "$(status -H "X-API-Token: $first" "$inventory")" = 200 ] || fail "inventory request failed"
docker exec "$name" test -s /var/www/html/data/evershelf.db || fail "database not in persistent storage"
for f in .env evershelf.db; do
  [ "$(status "$base/data/$f")" = 403 ] || fail "data/$f is exposed"
done

docker rm -f "$name" >/dev/null
docker run -d --name "$name" -p 127.0.0.1:8099:80 -v "$data:/var/www/html/data" "$image" >/dev/null
wait_up
[ "$(token)" = "$first" ] || fail "settings were lost when the container was replaced"
[ "$(status -H "X-API-Token: $first" "$inventory")" = 200 ] || fail "inventory failed after replacement"
echo "Smoke test passed"
