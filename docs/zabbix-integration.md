# Zabbix Integration

## Overview

This project can be integrated with Zabbix to centralize Linux patching checks and execution.

Zabbix integration is optional. The Ansible workflow can also be executed manually, through cron, AWX, Jenkins or another automation platform.

## Recommended design

Zabbix should not connect directly to every managed server to install updates.

The recommended workflow is:

    Zabbix Server
         |
         v
    Ansible Control Node
         |
         v
    Managed Linux Servers

Zabbix starts a script on the Ansible control node.

The Ansible control node performs:

- Inventory validation
- Connectivity checks
- Playbook syntax validation
- Package updates
- Log generation

## Script examples

A Zabbix action or media type can call the pre-check script:

    /opt/zabbix-linux-autopatching/scripts/precheck.sh

The complete update workflow can be started with:

    /opt/zabbix-linux-autopatching/scripts/run_updates.sh

The installation path can be changed according to the environment.

## Zabbix server permissions

The Zabbix service account must have permission to:

- Execute the required scripts
- Read the Ansible inventory
- Read the playbook
- Write to the log directory
- Use the required SSH credentials

Do not grant unrestricted sudo access when it is not necessary.

Use the minimum permissions required by the environment.

## Example Zabbix item

A custom item can execute the pre-check script and return its exit status.

Example user parameter:

    UserParameter=linux.autopatching.precheck,/opt/zabbix-linux-autopatching/scripts/precheck.sh >/dev/null 2>&1; echo $?

Suggested result interpretation:

- 0: pre-check successful
- Any other value: pre-check failed

## Example trigger

A trigger can detect a failed pre-check when the returned value is different from zero.

The exact expression depends on the Zabbix version and template configuration.

## Logging

The update script creates timestamped files inside:

    logs/

Generated logs are excluded from Git.

In production, consider using:

- Log rotation
- Restricted file permissions
- Centralized log collection
- Defined retention periods

## Security recommendations

- Keep real inventories outside version control
- Use SSH keys protected with appropriate permissions
- Store secrets with Ansible Vault or another secret manager
- Restrict script execution to authorized users
- Limit sudo permissions
- Test the workflow in a non-production environment
- Use maintenance windows for production patching

## Important note

This repository provides a reusable integration example.

Zabbix actions, permissions, paths and credentials must be adapted and tested for each environment.
