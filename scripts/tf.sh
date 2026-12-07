#!/bin/bash
# tf.sh - Run Terraform via Docker (no local Terraform install needed)
#
# Usage: ./scripts/tf.sh <terraform-args>
#   Example: ./scripts/tf.sh init
#            ./scripts/tf.sh validate
#            ./scripts/tf.sh plan -out=tfplan
#            ./scripts/tf.sh apply -auto-approve tfplan
#
# Mounts the ENTIRE project root at /tf so relative ../../modules paths work,
# and runs Terraform from your current directory inside the container.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
WORKDIR="$(pwd)"
AWS_DIR="${HOME}/.aws"

if [ ! -d "${AWS_DIR}" ]; then
  echo "ERROR: ~/.aws not found. Run 'aws configure' first."
  exit 1
fi

# Relative path of the current directory inside the project root
REL="${WORKDIR#${PROJECT_ROOT}}"
REL="${REL#/}"
if [ -z "${REL}" ]; then
  REL="."
fi

docker run --rm \
  -e AWS_REGION="${AWS_REGION:-us-east-1}" \
  -e AWS_DEFAULT_REGION="${AWS_DEFAULT_REGION:-us-east-1}" \
  -v "${AWS_DIR}:/root/.aws:ro" \
  -v "${PROJECT_ROOT}:/tf" \
  -w "/tf/${REL}" \
  hashicorp/terraform:1.6.6 "$@"
