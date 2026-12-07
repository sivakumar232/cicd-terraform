# Makefile - CI/CD Pipeline with Terraform on AWS
#
# Common development tasks for managing the Terraform infrastructure
# and Python backend application.

.PHONY: help init plan apply destroy validate fmt clean \
        backend-init backend-apply \
        dev-init dev-plan dev-apply dev-destroy \
        staging-init staging-plan staging-apply staging-destroy \
        prod-init prod-plan prod-apply prod-destroy \
        app-build app-run app-test \
        docker-build docker-push docker-run \
        format lint

# Default target
help: ## Show this help message
	@echo "CI/CD Pipeline with Terraform on AWS - Makefile"
	@echo ""
	@echo "Usage: make <target>"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-25s\033[0m %s\n", $$1, $$2}'

# ---------------------------------------------------------
# Terraform Backend (Bootstrap S3 + DynamoDB)
# ---------------------------------------------------------
backend-init: ## Initialize backend (S3 + DynamoDB for state)
	cd terraform/backend && terraform init

backend-apply: ## Apply backend infrastructure
	cd terraform/backend && terraform apply -auto-approve

backend-destroy: ## Destroy backend infrastructure
	cd terraform/backend && terraform destroy -auto-approve

# ---------------------------------------------------------
# Dev Environment
# ---------------------------------------------------------
dev-init: ## Initialize dev environment
	cd terraform/environments/dev && terraform init

dev-plan: ## Plan dev environment changes
	cd terraform/environments/dev && terraform plan -out=tfplan

dev-apply: ## Apply dev environment changes
	cd terraform/environments/dev && terraform apply -auto-approve

dev-destroy: ## Destroy dev environment
	cd terraform/environments/dev && terraform destroy -auto-approve

dev-output: ## Show dev environment outputs
	cd terraform/environments/dev && terraform output

# ---------------------------------------------------------
# Staging Environment
# ---------------------------------------------------------
staging-init: ## Initialize staging environment
	cd terraform/environments/staging && terraform init

staging-plan: ## Plan staging environment changes
	cd terraform/environments/staging && terraform plan -out=tfplan

staging-apply: ## Apply staging environment changes
	cd terraform/environments/staging && terraform apply -auto-approve

staging-destroy: ## Destroy staging environment
	cd terraform/environments/staging && terraform destroy -auto-approve

staging-output: ## Show staging environment outputs
	cd terraform/environments/staging && terraform output

# ---------------------------------------------------------
# Production Environment
# ---------------------------------------------------------
prod-init: ## Initialize prod environment
	cd terraform/environments/prod && terraform init

prod-plan: ## Plan prod environment changes
	cd terraform/environments/prod && terraform plan -out=tfplan

prod-apply: ## Apply prod environment changes
	cd terraform/environments/prod && terraform apply -auto-approve

prod-destroy: ## Destroy prod environment
	cd terraform/environments/prod && terraform destroy -auto-approve

prod-output: ## Show prod environment outputs
	cd terraform/environments/prod && terraform output

# ---------------------------------------------------------
# Validation & Formatting
# ---------------------------------------------------------
validate: ## Validate all Terraform configurations
	./scripts/validate-tf.sh all

validate-dev: ## Validate dev environment
	./scripts/validate-tf.sh dev

validate-staging: ## Validate staging environment
	./scripts/validate-tf.sh staging

validate-prod: ## Validate production environment
	./scripts/validate-tf.sh prod

fmt: ## Format Terraform files
	find terraform -name "*.tf" -execdir terraform fmt \;

fmt-check: ## Check Terraform formatting (CI)
	find terraform -name "*.tf" -execdir terraform fmt -check \;

lint: ## Run tflint on all Terraform configurations
	find terraform -name "*.tf" -execdir tflint --init \;
	find terraform -name "*.tf" -execdir tflint \;

# ---------------------------------------------------------
# Python Backend Application
# ---------------------------------------------------------
app-build: ## Build Docker image for the Python backend
	docker build -t ci-cd-backend:latest ./app

app-run: ## Run the Python backend locally with Docker Compose
	docker-compose -f ./app/docker-compose.yml up

app-stop: ## Stop the local Python backend
	docker-compose -f ./app/docker-compose.yml down

app-test: ## Run health check on local backend
	curl -s http://localhost:5000/health | python3 -m json.tool

# ---------------------------------------------------------
# Docker Operations
# ---------------------------------------------------------
docker-build: ## Alias for app-build
	docker build -t ci-cd-backend:latest ./app

docker-run: ## Run the backend container locally
	docker run -p 5000:5000 \
		-e APP_NAME=ci-cd-demo-backend \
		-e APP_VERSION=1.0.0 \
		-e ENVIRONMENT=dev \
		ci-cd-backend:latest

docker-push: ## Push Docker image to ECR (requires AWS credentials)
	@echo "Please set AWS_REGION and ECR_REPO_URI environment variables"
	docker tag ci-cd-backend:latest \${ECR_REPO_URI}:latest
	docker push \${ECR_REPO_URI}:latest

# ---------------------------------------------------------
# Cleanup
# ---------------------------------------------------------
clean: ## Remove .terraform directories and lock files
	find . -name ".terraform" -type d -exec rm -rf {} + 2>/dev/null || true
	find . -name ".terraform.lock.hcl" -delete 2>/dev/null || true
	find . -name "tfplan" -delete 2>/dev/null || true
	@echo "Cleanup complete"

# ---------------------------------------------------------
# Full pipeline (dev)
# ---------------------------------------------------------
dev-up: backend-apply dev-init dev-apply ## Bootstrap backend and deploy dev environment

dev-down: dev-destroy backend-destroy ## Destroy dev environment and backend
