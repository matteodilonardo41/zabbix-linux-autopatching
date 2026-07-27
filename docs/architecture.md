# Architecture

## Purpose

This project provides a reusable workflow for patching Debian and Ubuntu servers with Ansible.

The solution separates configuration, validation, execution and logging to make the process safer and easier to reuse.

## Workflow

    Administrator
         |
         v
    scripts/run_updates.sh
         |
         v
    scripts/precheck.sh
         |
         |-- Verify Ansible installation
         |-- Verify inventory file
         |-- Verify playbook file
         |-- Validate playbook syntax
         `-- Test host connectivity
         |
         v
    playbooks/linux_update.yml
         |
         |-- Validate operating system
         |-- Update APT cache
         |-- Install available updates
         |-- Remove unused packages
         `-- Detect reboot requirement
         |
         v
    Timestamped log file

## Components

### Inventory

The inventory defines the Linux servers managed by Ansible.

The repository includes only an example inventory:

    inventory/hosts.example.ini

The real inventory must be created locally as:

    inventory/hosts.ini

The real inventory is excluded from Git through the .gitignore file.

### Pre-check script

The pre-check script prevents the patching workflow from starting when:

- Ansible is unavailable
- The inventory is missing
- The playbook is missing
- The playbook syntax is invalid
- One or more managed hosts are unreachable

### Update script

The update script runs the pre-check and starts the Ansible playbook only when all validations succeed.

Standard output and errors are written to a timestamped log file.

### Ansible playbook

The playbook currently supports Debian-based operating systems.

It does not reboot managed servers automatically.

Instead, it reports whether the file below exists:

    /var/run/reboot-required

## Security considerations

The project does not store:

- Real server addresses
- Passwords
- SSH private keys
- Ansible Vault secrets
- Telegram tokens
- Generated logs

Sensitive and environment-specific files must remain outside version control.
