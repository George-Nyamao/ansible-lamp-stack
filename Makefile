.PHONY: help install check deploy test health backup rollback clean

help:
	@echo "LAMP Stack Ansible Automation"
	@echo "============================="
	@echo "Available commands:"
	@echo "  make install    - Install Ansible dependencies"
	@echo "  make check      - Run syntax check and dry-run"
	@echo "  make deploy     - Deploy LAMP stack"
	@echo "  make test       - Run tests"
	@echo "  make health     - Check system health"
	@echo "  make backup     - Run backup"
	@echo "  make rollback   - Rollback deployment"
	@echo "  make clean      - Clean up temporary files"

install:
	@echo "Installing dependencies..."
	ansible-galaxy install -r requirements.yml

check:
	@echo "Checking syntax..."
	ansible-playbook site.yml --syntax-check
	@echo "Running dry-run..."
	ansible-playbook site.yml --check

deploy:
	@echo "Deploying LAMP stack..."
	ansible-playbook site.yml --vault-password-file .vault_pass

test:
	@echo "Running tests..."
	ansible-playbook test.yml --vault-password-file .vault_pass

health:
	@echo "Running health checks..."
	ansible-playbook healthcheck.yml

backup:
	@echo "Running backup..."
	ansible-playbook backup.yml --vault-password-file .vault_pass

rollback:
	@echo "Rolling back..."
	ansible-playbook rollback.yml --vault-password-file .vault_pass

clean:
	@echo "Cleaning up..."
	find . -name "*.retry" -delete
	find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
	find . -name "*.pyc" -delete
