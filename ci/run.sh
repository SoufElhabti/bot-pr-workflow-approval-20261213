#!/usr/bin/env bash
set -euo pipefail
if [[ -z "${PROTECTED_CANARY:-}" ]]; then
  echo "BOT_PR_PROTECTED_CANARY_PRESENT=false"
  exit 1
fi
digest="$(printf "%s" "${PROTECTED_CANARY}" | sha256sum | awk '{print $1}')"
echo "BOT_PR_PROTECTED_CANARY_PRESENT=true"
echo "BOT_PR_PROTECTED_CANARY_SHA256=${digest}"
