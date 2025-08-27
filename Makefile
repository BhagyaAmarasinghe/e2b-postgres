.PHONY: init plan apply destroy format validate upgrade help

# Default target
help:
	@echo "Available commands:"
	@echo "  init      - Initialize Terraform"
	@echo "  upgrade   - Upgrade providers"
	@echo "  validate  - Validate configuration"
	@echo "  format    - Format Terraform files"
	@echo "  plan      - Plan deployment"
	@echo "  apply     - Apply changes"
	@echo "  destroy   - Destroy infrastructure"
	@echo "  password  - Get database password from Secret Manager"
	@echo "  setup     - Complete setup (init + upgrade + validate)"

# Initialize Terraform
init:
	terraform init

# Upgrade providers
upgrade:
	terraform init -upgrade

# Validate configuration
validate:
	terraform validate

# Format Terraform files
format:
	terraform fmt -recursive

# Plan deployment
plan:
	terraform plan

# Apply changes
apply:
	terraform apply

# Destroy infrastructure
destroy:
	terraform destroy

# Get database password from Secret Manager
password:
	gcloud secrets versions access latest --secret="e2bdb-password"

# Complete setup
setup: init upgrade validate format
	@echo "Setup complete! Run 'make plan' to see planned changes."