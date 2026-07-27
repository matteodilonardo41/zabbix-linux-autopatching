#!/usr/bin/env bash

set -u

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INVENTORY="${1:-$PROJECT_DIR/inventory/hosts.ini}"
PLAYBOOK="$PROJECT_DIR/playbooks/linux_update.yml"

echo "=== Linux Autopatching Pre-check ==="
echo "Project:   $PROJECT_DIR"
echo "Inventory: $INVENTORY"
echo "Playbook:  $PLAYBOOK"
echo

if ! command -v ansible-playbook >/dev/null 2>&1; then
    echo "ERROR: ansible-playbook is not installed or not available in PATH."
    exit 1
fi

if [[ ! -f "$INVENTORY" ]]; then
    echo "ERROR: inventory not found: $INVENTORY"
    echo "Create it from:"
    echo "  cp $PROJECT_DIR/inventory/hosts.example.ini $PROJECT_DIR/inventory/hosts.ini"
    exit 1
fi

if [[ ! -f "$PLAYBOOK" ]]; then
    echo "ERROR: playbook not found: $PLAYBOOK"
    exit 1
fi

echo "[1/2] Checking playbook syntax..."
if ! ansible-playbook -i "$INVENTORY" "$PLAYBOOK" --syntax-check; then
    echo "ERROR: playbook syntax check failed."
    exit 1
fi

echo
echo "[2/2] Testing Ansible connectivity..."
if ! ansible all -i "$INVENTORY" -m ansible.builtin.ping; then
    echo "ERROR: one or more hosts did not respond."
    exit 1
fi

echo
echo "Pre-check completed successfully."
