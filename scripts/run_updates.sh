#!/usr/bin/env bash

set -uo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INVENTORY="${1:-$PROJECT_DIR/inventory/hosts.ini}"
PLAYBOOK="$PROJECT_DIR/playbooks/linux_update.yml"
LOG_DIR="$PROJECT_DIR/logs"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
LOG_FILE="$LOG_DIR/linux_update_$TIMESTAMP.log"

mkdir -p "$LOG_DIR"

echo "=== Linux Autopatching Run ==="
echo "Inventory: $INVENTORY"
echo "Log file:  $LOG_FILE"
echo

if ! "$PROJECT_DIR/scripts/precheck.sh" "$INVENTORY"; then
    echo "ERROR: pre-check failed. Updates were not started."
    exit 1
fi

echo
echo "Starting Linux updates..."

if ansible-playbook \
    -i "$INVENTORY" \
    "$PLAYBOOK" \
    2>&1 | tee "$LOG_FILE"; then
    echo
    echo "Update completed successfully."
    echo "Log saved to: $LOG_FILE"
else
    EXIT_CODE=${PIPESTATUS[0]}
    echo
    echo "ERROR: update failed with exit code $EXIT_CODE."
    echo "Check the log: $LOG_FILE"
    exit "$EXIT_CODE"
fi
