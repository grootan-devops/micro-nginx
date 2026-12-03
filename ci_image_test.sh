#!/usr/bin/env bash

set -euo pipefail

fail() {
  printf 'image test failed: %s\n' "$1" >&2
  exit 1
}

# Expected versions come from buildah.sh, so a version bump there is tested as built.
expected_version() {
  local name="$1" line pattern
  pattern="^${name}=\"([^\"]+)\"$"
  while IFS= read -r line; do
    if [[ "${line}" =~ ${pattern} ]]; then
      printf '%s' "${BASH_REMATCH[1]}"
      return 0
    fi
  done <buildah.sh
  fail "${name} is not set in buildah.sh"
}

[[ "$(id -u)" == "10001" ]] || fail "expected UID 10001, got $(id -u)"
[[ "$(id -g)" == "10001" ]] || fail "expected GID 10001, got $(id -g)"
nginx_version="$(expected_version NGINX_VERSION)"
[[ "$(nginx -version 2>&1)" == "nginx version: nginx/${nginx_version}" ]] || fail "unexpected Nginx version, want ${nginx_version}"
log_dir="${TMPDIR:-/tmp}/nginx-test"
mkdir -p "${log_dir}"
pid_file="${log_dir}/nginx.pid"
sed "s|^[[:space:]]*pid[[:space:]].*;|pid ${pid_file};|" \
  /etc/nginx/nginx.conf >"${log_dir}/nginx.conf"
nginx -c "${log_dir}/nginx.conf" -t
nginx -c "${log_dir}/nginx.conf" -g 'daemon off;' \
  >"${log_dir}/stdout.log" 2>"${log_dir}/stderr.log" &
nginx_pid=$!
cleanup() {
  kill "${nginx_pid}" 2>/dev/null || true
  wait "${nginx_pid}" 2>/dev/null || true
}
trap cleanup EXIT
sleep 2
kill -0 "${nginx_pid}" || fail "Nginx exited during startup"
! grep -Eiq 'emerg|alert|crit' "${log_dir}/stderr.log" || fail "Nginx emitted a critical startup error"
