# Ansible LAMP Stack Automation

Fully automated deployment of a production-ready LAMP (Linux, Apache, MySQL, PHP) stack using Ansible.

## Features
- ✅ Apache2 web server with virtual hosts
- ✅ MySQL 8.0 database with secure configuration
- ✅ PHP 8.1 with common extensions
- ✅ UFW firewall configuration
- ✅ SSL/TLS certificate support
- ✅ Automated backups
- ✅ Health checks and monitoring

## Quick Start

```bash
# Install dependencies
ansible-galaxy install -r requirements.yml

# Update inventory
nano inventory/hosts

# Run playbook
ansible-playbook site.yml
Project Structure
text
.
├── ansible.cfg
├── site.yml
├── inventory/
├── group_vars/
├── host_vars/
├── roles/
└── README.md
Requirements
Ansible 2.9+
Ubuntu 20.04/22.04 target servers
SSH access to target servers
Author
George Nyamao - https://github.com/George-Nyamao
