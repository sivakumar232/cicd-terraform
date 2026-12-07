#!/bin/bash
# validate-tf.sh - Validate Terraform configurations across all environments
#
# Usage: ./scripts/validate-tf.sh [environment]
#   environment: dev, staging, prod (default: all)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
TERRAFORM_DIR="${PROJECT_DIR}/terraform"

ENVIRONMENT="${1:-all}"

validate_environment() {
  local env=$1
  local env_dir="${TERRAFORM_DIR}/environments/${env}"

  if [ ! -d "${env_dir}" ]; then
    echo "ERROR: Environment directory not found: ${env_dir}"
    return 1
  fi

  echo "============================================"
  echo "Validating environment: ${env}"
  echo "============================================"

  cd "${env_dir}"

  # Initialize Terraform (download providers)
  echo "[1/4] Running terraform init..."
  terraform init -backend=false > /dev/null 2>&1 || {
    echo "  WARNING: terraform init failed (backend may not exist yet)"
  }

  # Validate syntax
  echo "[2/4] Running terraform validate..."
  if terraform validate; then
    echo "  [PASS] terraform validate succeeded"
  else
    echo "  [FAIL] terraform validate failed"
    return 1
  fi

  # Check formatting
  echo "[3/4] Running terraform fmt -check..."
  if terraform fmt -check -recursive; then
    echo "  [PASS] terraform fmt check passed"
  else
    echo "  [WARN] Formatting issues detected. Run: terraform fmt -recursive"
  fi

  # Check for required variables
  echo "[4/4] Checking required variables..."
  if [ -f "terraform.tfvars" ]; then
    echo "  [INFO] terraform.tfvars found"
  else
    echo "  [WARN] No terraform.tfvars found (defaults will be used)"
  fi

  echo ""
  echo "Validation complete for: ${env}"
  echo ""
}

# Main
case "${ENVIRONMENT}" in
  dev|staging|prod)
    validate_environment "${ENVIRONMENT}"
    ;;
  all)
    for env in dev staging prod; do
      validate_environment "${env}" || EXIT_CODE=1
    done
    ;;
  *)
    echo "Usage: $0 [dev|staging|prod|all]"
    echo "  Default: all"
    exit 1
    ;;
esac

if [ "${EXIT_CODE:-0}" -ne 0 ]; then
  echo "============================================"
  echo "VALIDATION FAILED"
  echo "============================================"
  exit 1
fi

echo "============================================"
echo "ALL VALIDATIONS PASSED"
echo "============================================"