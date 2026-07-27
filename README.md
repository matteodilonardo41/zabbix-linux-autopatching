# Zabbix Linux Autopatching

A reusable Linux patching solution based on Ansible, with pre-checks, execution logging and optional integration with Zabbix.

## Overview

This project automates package updates on Debian and Ubuntu servers.

Main features:

- Ansible inventory example
- Operating system validation
- APT cache update
- Package upgrades
- Removal of unused packages
- Reboot-required detection
- Pre-execution checks
- Timestamped execution logs
- Optional Zabbix integration

## Project structure

    zabbix-linux-autopatching/
    |-- docs/
    |   |-- architecture.md
    |   `-- zabbix-integration.md
    |-- inventory/
    |   `-- hosts.example.ini
    |-- logs/
    |   `-- .gitkeep
    |-- playbooks/
    |   `-- linux_update.yml
    |-- scripts/
    |   |-- precheck.sh
    |   `-- run_updates.sh
    |-- templates/
    |   `-- telegram.conf.example
    |-- .gitignore
    |-- LICENSE
    `-- README.md

## Requirements

- Linux control node
- Ansible
- SSH access to managed servers
- Python 3 on managed servers
- sudo privileges

## Quick start

Clone the repository:

    git clone https://github.com/matteodilonardo41/zabbix-linux-autopatching.git
    cd zabbix-linux-autopatching

Create the local inventory:

    cp inventory/hosts.example.ini inventory/hosts.ini

Edit the inventory:

    nano inventory/hosts.ini

Run the pre-check:

    ./scripts/precheck.sh

Run the update process:

    ./scripts/run_updates.sh

## Safety

The project does not automatically reboot managed servers.

After patching, the playbook reports whether a reboot is required.

Real inventories, credentials, generated logs and notification configuration files are excluded through the .gitignore file.

## Supported systems

- Debian
- Ubuntu

## Validation

Validate the playbook syntax with:

    ansible-playbook -i inventory/hosts.example.ini playbooks/linux_update.yml --syntax-check

## License

This project is released under the MIT License.
