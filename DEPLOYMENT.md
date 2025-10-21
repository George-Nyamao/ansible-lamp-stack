# LAMP Stack Deployment Guide

## Prerequisites

### On Control Node (your machine)
- Ansible 2.9 or higher
- Python 3.6+
- SSH client
- Git

### On Target Servers
- Ubuntu 20.04/22.04 LTS
- Python 3
- SSH server running
- Sudo privileges for deployment user

## Initial Setup

### 1. Clone Repository

```bash
git clone https://github.com/yourusername/ansible-lamp-stack.git
cd ansible-lamp-stack
```

### 2. Configure Inventory

Edit `inventory/hosts` with your server details:

```ini
[webservers]
web1 ansible_host=YOUR_WEB_SERVER_IP

[databases]
db1 ansible_host=YOUR_DB_SERVER_IP
```

### 3. Set Up Vault Password

```bash
echo "your-strong-password" > .vault_pass
chmod 600 .vault_pass
```

### 4. Configure Variables

Edit variables in `group_vars/`:
- `all.yml` - Global settings
- `webservers.yml` - Web server settings
- `databases.yml` - Database settings

### 5. Update Vault Secrets

```bash
ansible-vault edit group_vars/vault.yml --vault-password-file .vault_pass
```

Change:
- `vault_mysql_root_password`
- `vault_app_db_password`

## Deployment Steps

### Step 1: Test Connection

```bash
ansible lamp -m ping
```

### Step 2: Syntax Check

```bash
make check
# or
ansible-playbook site.yml --syntax-check
```

### Step 3: Dry Run

```bash
ansible-playbook site.yml --check --vault-password-file .vault_pass
```

### Step 4: Deploy

```bash
make deploy
# or
ansible-playbook site.yml --vault-password-file .vault_pass
```

### Step 5: Run Tests

```bash
make test
# or
ansible-playbook test.yml --vault-password-file .vault_pass
```

### Step 6: Health Check

```bash
make health
# or
ansible-playbook healthcheck.yml
```

## Accessing Your Application

After successful deployment:

1. **Web Server**: `http://YOUR_WEB_SERVER_IP`
2. **PHP Info**: `http://YOUR_WEB_SERVER_IP/info.php`
3. **DB Test**: `http://YOUR_WEB_SERVER_IP/db_test.php`

## Post-Deployment Tasks

### Remove Test Files (Production)

```bash
ansible webservers -m file -a "path=/var/www/example.com/html/info.php state=absent" --become
ansible webservers -m file -a "path=/var/www/example.com/html/db_test.php state=absent" --become
```

### Set Up SSL Certificate

```bash
# Install Certbot
ansible webservers -m apt -a "name=certbot,python3-certbot-apache state=present" --become

# Get certificate
ansible webservers -m shell -a "certbot --apache -d example.com -d www.example.com --non-interactive --agree-tos --email admin@example.com" --become
```

## Maintenance

### Daily Backups

Backups run automatically at 2 AM. Manual backup:

```bash
make backup
```

### Update System

```bash
ansible-playbook maintenance.yml -e "maintenance_action=update" --vault-password-file .vault_pass
```

### Restart Services

```bash
ansible-playbook maintenance.yml -e "maintenance_action=restart" --vault-password-file .vault_pass
```

### Clean Up

```bash
ansible-playbook maintenance.yml -e "maintenance_action=cleanup" --vault-password-file .vault_pass
```

## Troubleshooting

### Check Service Status

```bash
ansible lamp -m shell -a "systemctl status apache2" --become
ansible lamp -m shell -a "systemctl status mysql" --become
```

### View Logs

```bash
# Apache logs
ansible webservers -m shell -a "tail -50 /var/log/apache2/error.log" --become

# MySQL logs
ansible databases -m shell -a "tail -50 /var/log/mysql/error.log" --become

# PHP logs
ansible webservers -m shell -a "tail -50 /var/log/php_errors.log" --become
```

### Check Connectivity

```bash
# From control node to target
ansible lamp -m ping

# From web server to database
ansible webservers -m shell -a "nc -zv DB_SERVER_IP 3306" --become
```

## Rollback

If something goes wrong:

```bash
make rollback
# or
ansible-playbook rollback.yml --vault-password-file .vault_pass
```

## Security Best Practices

1. **Change Default Passwords**: Always use strong, unique passwords
2. **Remove Test Files**: Delete info.php and db_test.php in production
3. **Enable Firewall**: UFW is configured automatically
4. **Regular Updates**: Run updates weekly
5. **Monitor Logs**: Check logs regularly for suspicious activity
6. **Backup Regularly**: Automated backups are configured
7. **Use SSL/TLS**: Install Let's Encrypt certificates
8. **Limit Database Access**: Restrict MySQL to specific IPs

## Additional Resources

- [Ansible Documentation](https://docs.ansible.com/)
- [Apache Documentation](https://httpd.apache.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [PHP Documentation](https://www.php.net/docs.php)

## Support

For issues or questions:
- Open an issue on GitHub
- Check existing documentation
- Review logs for error messages

