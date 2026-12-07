#!/bin/bash
# cleanup.sh - Destroy Terraform infrastructure for a given environment
#
# Usage: ./scripts/cleanup.sh <environment> [aws_region]
#   environment: dev, staging, prod
#   aws_region: AWS region (default: us-east-1)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
TERRAFORM_DIR="${PROJECT_DIR}/terraform"

ENVIRONMENT="${1:-}"
AWS_REGION="${2:-us-east-1}"

if [ -z "${ENVIRONMENT}" ]; then
  echo "Usage: $0 <environment> [aws_region]"
  echo "  environment: dev, staging, prod"
  echo "  aws_region:  AWS region (default: us-east-1)"
  exit 1
fi

ENV_DIR="${TERRAFORM_DIR}/environments/${ENVIRONMENT}"

if [ ! -d "${ENV_DIR}" ]; then
  echo "ERROR: Environment directory not found: ${ENV_DIR}"
  exit 1
fi

echo "============================================"
echo "WARNING: This will DESTROY all infrastructure"
echo "Environment: ${ENVIRONMENT}"
echo "Region: ${AWS_REGION}"
echo "============================================"
echo ""

# Safety confirmation
read -p "Type 'destroy' to confirm: " CONFIRM
if [ "${CONFIRM}" != "destroy" ]; then
  echo "Aborted."
  exit 0
fi

cd "${ENV_DIR}"

echo "[1/3] Initializing Terraform..."
terraform init

echo "[2/3] Planning destroy..."
terraform plan -destroy -out=destroy.tfplan

echo "[3/3] Applying destroy..."
terraform apply -auto-approve destroy.tfplan

echo ""
echo "============================================"
echo "Destroy complete for: ${ENVIRONMENT}"
echo "============================================"