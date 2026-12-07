# CI/CD Pipeline with Terraform on AWS — Running Guide

This guide walks you through the complete end-to-end process of running this project,
from prerequisites to production deployment and cleanup.

---

## Prerequisites

### 1. Install Required Tools

| Tool | Version | Install Command |
|------|---------|-----------------|
| Terraform | ≥ 1.6.0 | https://developer.hashicorp.com/terraform/downloads |
| AWS CLI | ≥ 2.0 | https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html |
| Docker | ≥ 24.0 | https://docs.docker.com/engine/install/ |
| Git | ≥ 2.0 | https://git-scm.com/downloads |
| curl | any | Usually pre-installed on Linux/macOS |

Verify installations:
```bash
terraform version
aws --version
docker --version
git --version
```

---

## Phase 0: AWS Account & IAM Setup

### 1. Create AWS Account / Sign In

- Go to https://aws.amazon.com/ and create or sign in to your AWS account.
- Note your **AWS Account ID** (you'll need it for ECR and IAM roles).

### 2. Create IAM User with Programmatic Access

```bash
aws configure
# Enter:
# AWS Access Key ID: <your-access-key>
# AWS Secret Access Key: <your-secret-key>
# Default region name: us-east-1
# Default output format: json
```

### 3. Create IAM Role for GitHub Actions (OIDC)

For secure CI/CD, create an IAM role that GitHub Actions can assume via OIDC:

1. In AWS IAM Console → Identity providers → Add provider → OpenID Connect
   - Provider URL: `https://token.actions.githubusercontent.com`
   - Audience: `sts.amazonaws.com`

2. Create IAM role with trust policy allowing GitHub Actions to assume it.

3. Attach permissions: `AdministratorAccess` (for learning) or least-privilege policies.

4. Note the **Role ARN** — you'll add it to GitHub Secrets as `AWS_ROLE_ARN`.

---

## Phase 1: GitHub Repository Setup

### 1. Clone or Initialize Repository

```bash
cd /home/sivakumar/Documents/aws/summer_internship_project

# If starting fresh
git init
git add .
git commit -m "Initial commit: CI/CD Terraform project"
```

### 2. Add GitHub Secrets

In your GitHub repository: **Settings → Secrets and variables → Actions → New repository secret**

| Secret Name | Value | Description |
|-------------|-------|-------------|
| `AWS_ROLE_ARN` | `arn:aws:iam::<ACCOUNT_ID>:role/<role-name>` | IAM role for GitHub Actions |
| `TF_API_TOKEN` | (Optional) | Terraform Cloud/API token if using Terraform Cloud |

### 3. Enable Branch Protection

In GitHub: **Settings → Branches → Add branch protection rule**

- Branch name pattern: `main`
- ✅ Require a pull request before merging
- ✅ Require status checks to pass before merging
- ✅ Restrict pushes to main (admin only)

---

## Phase 2: Bootstrap Terraform Backend (S3 + DynamoDB)

The backend stores Terraform state remotely with locking.

### 1. Update Bucket Name (Must Be Globally Unique)

Edit `terraform/backend/main.tf`:
```hcl
variable "state_bucket_name" {
  default = "ci-cd-terraform-state-<your-unique-suffix>"  # Change this!
}
```

### 2. Initialize and Apply Backend

```bash
cd terraform/backend

# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Apply (creates S3 bucket + DynamoDB table)
terraform apply -auto-approve
```

### 3. Save Backend Outputs

After apply, note these outputs:
- `state_bucket_name` → e.g., `ci-cd-terraform-state-abc123`
- `dynamodb_table_name` → e.g., `terraform-lock-table`

Update each environment's `backend.tf` with these values:

**dev:** `terraform/environments/dev/backend.tf`
**staging:** `terraform/environments/staging/backend.tf`
**prod:** `terraform/environments/prod/backend.tf`

Example:
```hcl
terraform {
  backend "s3" {
    bucket         = "ci-cd-terraform-state-abc123"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}
```

---

## Phase 3: Deploy Dev Environment

### 1. Initialize Dev Environment

```bash
cd /home/sivakumar/Documents/aws/summer_internship_project/terraform/environments/dev

terraform init
```

### 2. Review Plan

```bash
terraform plan -out=tfplan
```

### 3. Apply Infrastructure

```bash
terraform apply -auto-approve tfplan
```

### 4. Get ALB DNS Name

```bash
terraform output alb_dns_name
```

### 5. Verify Application

```bash
# Replace <ALB-DNS> with the output from above
curl http://<ALB-DNS>/
curl http://<ALB-DNS>/health
```

Expected `/health` response:
```json
{
  "status": "healthy",
  "app": "ci-cd-demo-backend",
  "version": "1.0.0",
  "environment": "dev"
}
```

---

## Phase 4: Build and Deploy Python Backend (Docker → ECR)

### 1. Create ECR Repository

```bash
aws ecr create-repository --repository-name ci-cd-backend --region us-east-1
```

### 2. Login to ECR

```bash
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com
```

### 3. Build and Push Image

```bash
cd app

# Build
docker build -t <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/ci-cd-backend:latest .

# Push
docker push <ACCOUNT_ID>.dkr.ecr.us-east-1.amazonaws.com/ci-cd-backend:latest
```

### 4. Update EC2 User Data (Optional)

The EC2 user data in `terraform/environments/dev/main.tf` already pulls from ECR.
After the first `terraform apply`, instances will pull the latest image on refresh.

### 5. Trigger Auto Scaling Group Refresh (to deploy new image)

```bash
ASG_NAME=$(cd terraform/environments/dev && terraform output -raw autoscaling_group_name)

aws autoscaling start-instance-refresh \
  --auto-scaling-group-name "$ASG_NAME" \
  --region us-east-1
```

Wait 2–3 minutes, then verify:
```bash
curl http://<ALB-DNS>/health
```

---

## Phase 5: Deploy Staging Environment

### 1. Initialize Staging

```bash
cd /home/sivakumar/Documents/aws/summer_internship_project/terraform/environments/staging

terraform init
```

### 2. Plan and Apply

```bash
terraform plan -out=tfplan
terraform apply -auto-approve tfplan
```

### 3. Verify Staging

```bash
terraform output alb_dns_name
curl http://<STAGING-ALB-DNS>/health
```

---

## Phase 6: Deploy Production Environment (with Approval Gate)

### 1. Initialize Prod

```bash
cd /home/sivakumar/Documents/aws/summer_internship_project/terraform/environments/prod

terraform init
```

### 2. Plan (Review Carefully)

```bash
terraform plan -out=tfplan
```

### 3. Apply (Production — requires caution)

```bash
# Manual approval recommended before this step
terraform apply -auto-approve tfplan
```

### 4. Verify Production

```bash
terraform output alb_dns_name
curl http://<PROD-ALB-DNS>/health
```

---

## Phase 6 (Alternative): Using GitHub Actions CI/CD

If you've configured GitHub Secrets (`AWS_ROLE_ARN`), the pipeline runs automatically:

| Trigger | Workflow | Action |
|---------|----------|--------|
| Pull Request to `develop`/`main` | `terraform-plan.yml` | Runs `terraform plan`, comments on PR |
| Push to `develop` | `terraform-apply.yml` | Applies to dev environment |
| Push to `main` | `terraform-apply-prod.yml` | Applies to staging, then prod (approval gate) |
| Push to `develop`/`main` (app changes) | `app-build-deploy.yml` | Builds Docker, pushes to ECR, deploys |

Monitor at: **GitHub Repository → Actions tab**

---

## Using Makefile Shortcuts

From the project root:

```bash
# Show all available targets
make help

# Bootstrap backend (S3 + DynamoDB)
make backend-init
make backend-apply

# Dev environment
make dev-init
make dev-plan
make dev-apply
make dev-output

# Staging environment
make staging-init
make staging-plan
make staging-apply

# Production environment
make prod-init
make prod-plan
make prod-apply

# Validate all Terraform configs
make validate

# Format Terraform files
make fmt

# Build Docker image
make app-build

# Run backend locally
make app-run
make app-test

# Clean up .terraform directories
make clean
```

---

## Rollback Procedures

### Infrastructure Rollback

```bash
cd terraform/environments/dev

# Revert to previous plan file
terraform apply tfplan-previous

# Or revert Git commit and re-apply
git revert <commit-hash>
terraform apply -auto-approve
```

### State Rollback (if state file corrupted)

```bash
aws s3api list-object-versions --bucket <STATE-BUCKET> --prefix dev/terraform.tfstate

# Copy previous version back
aws s3api copy-object \
  --bucket <STATE-BUCKET> \
  --copy-source <STATE-BUCKET>/dev/terraform.tfstate?versionId=<VERSION_ID> \
  --key dev/terraform.tfstate
```

### Application Rollback

```bash
# Revert to previous Docker image tag
aws ecr describe-images --repository-name ci-cd-backend

# Update ASG to use previous image (via user_data change + instance refresh)
```

---

## Cleanup / Destroy

### Destroy Specific Environment

```bash
cd /home/sivakumar/Documents/aws/summer_internship_project

# Using script
./scripts/cleanup.sh dev us-east-1

# Or manually
cd terraform/environments/dev
terraform destroy -auto-approve
```

### Destroy Backend (Last — after all environments destroyed)

```bash
cd terraform/backend
terraform destroy -auto-approve
```

⚠️ **Warning:** Destroying the backend deletes all Terraform state. Do this only when you're done with the project.

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| `terraform init` fails: backend not found | Run `make backend-apply` first, then update environment `backend.tf` files |
| `terraform apply` fails: state lock | Wait 30 seconds, or run `terraform force-unlock <LOCK-ID>` |
| ALB health check failing | Wait 2–3 minutes for instances to boot; check security groups allow port 5000 |
| Docker push to ECR fails | Run `aws ecr get-login-password ... \| docker login ...` again |
| GitHub Actions: AWS credentials error | Verify `AWS_ROLE_ARN` secret is set and IAM role trust policy allows GitHub OIDC |
| `t3.micro` instances unavailable | Change `instance_type` in `terraform.tfvars` to `t3.nano` or `t4g.micro` |

---

## Quick Start Summary (One-Page)

```bash
# 1. Install tools (Terraform, AWS CLI, Docker, Git)
# 2. aws configure
# 3. Create GitHub repo, add AWS_ROLE_ARN secret
# 4. Edit terraform/backend/main.tf (unique bucket name)
# 5. cd terraform/backend && terraform init && terraform apply -auto-approve
# 6. Update backend.tf in dev/staging/prod with bucket name from step 5
# 7. cd terraform/environments/dev && terraform init && terraform apply -auto-approve
# 8. terraform output alb_dns_name  →  curl http://<DNS>/health
# 9. Build & push Docker to ECR
# 10. aws autoscaling start-instance-refresh --auto-scaling-group-name <ASG>
# 11. Repeat steps 7-10 for staging and prod
```

---

## Project File Structure Reference

```
/home/sivakumar/Documents/aws/summer_internship_project/
├── RUNNING_GUIDE.md              # This file
├── CI_CD_Pipeline_Terraform_AWS_Plan.md   # Full project plan with Mermaid diagrams
├── Reference_Analysis_Project_Mapping.md  # Reference doc analysis
├── Makefile                      # Shortcut commands
├── .github/workflows/            # GitHub Actions CI/CD (4 workflows)
│   ├── terraform-plan.yml
│   ├── terraform-apply.yml
│   ├── terraform-apply-prod.yml
│   └── app-build-deploy.yml
├── scripts/
│   ├── validate-tf.sh            # Validate all environments
│   └── cleanup.sh                # Destroy environment
├── app/                          # Python backend
│   ├── main.py                   # Flask app (/, /health, /api/hello, /api/echo)
│   ├── Dockerfile                # Multi-stage Docker build
│   ├── docker-compose.yml        # Local dev
│   └── requirements.txt
└── terraform/
    ├── backend/                  # S3 + DynamoDB state bootstrap
    ├── modules/                  # VPC, Security Groups, IAM, EC2, ALB
    └── environments/             # dev, staging, prod
```

---

*End of Running Guide. Follow each phase in order for a successful deployment.*