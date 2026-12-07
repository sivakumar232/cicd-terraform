# CI/CD Pipeline with Terraform on AWS — Complete Implementation Plan

**Project:** Summer Internship Project — CI/CD Pipeline with Terraform on AWS  
**Author:** [Your Name]  
**Date:** Mon Dec 07 2026  
**Status:** Draft / Planning Phase  
**Target Platform:** Amazon Web Services (AWS)  
**Infrastructure as Code:** Terraform  
**CI/CD Tool:** GitHub Actions / GitLab CI / AWS CodePipeline (recommendation included)

---

## 1. Executive Summary

This plan outlines the design, implementation, and maintenance of a Continuous Integration / Continuous Deployment (CI/CD) pipeline on AWS using Terraform for Infrastructure as Code (IaC). The pipeline will automate the provisioning of AWS infrastructure, application builds, testing, and deployment to multiple environments (dev, staging, prod) with proper state management, security controls, and rollback capabilities.

---

## 2. Objectives

| # | Objective | Success Criteria |
|---|-----------|------------------|
| 1 | Provision AWS infrastructure using Terraform | All infrastructure defined in `.tf` files; no manual console changes |
| 2 | Automate infrastructure lifecycle (plan → apply → destroy) | Terraform runs triggered via CI/CD on pull requests and merges |
| 3 | Deploy application code automatically | Code changes deployed to dev on merge to `main`; staged approvals for prod |
| 4 | Manage Terraform state remotely and securely | State stored in S3 with DynamoDB locking and encryption |
| 5 | Enforce security and compliance | IAM least privilege, secrets in AWS Secrets Manager / GitHub Secrets, no hardcoded credentials |
| 6 | Enable multi-environment support | Separate workspaces or directories for dev/staging/prod |
| 7 | Provide rollback mechanism | Ability to revert infrastructure and application to previous known-good state |

---

## 3. High-Level Architecture

```
┌─────────────┐      ┌──────────────┐      ┌─────────────────┐
│  Developer  │      │   Git Repo   │      │   CI/CD Tool    │
│  (Feature)  │─────►│  (GitHub)    │─────►│ (GitHub Actions)│
└─────────────┘      └──────────────┘      └─────────────────┘
                                                     │
              ┌──────────────────────────────────────┼──────────────────────────┐
              ▼                                      ▼                          ▼
     ┌──────────────┐                        ┌──────────────┐         ┌──────────────┐
     │ Terraform    │                        │   Build &    │         │   Deploy     │
     │ Plan / Apply │                        │   Test       │         │   to AWS     │
     └──────────────┘                        └──────────────┘         └──────────────┘
              │                                             │
              ▼                                             ▼
     ┌──────────────┐                        ┌─────────────────────────┐
     │  S3 + Dynamo │  Terraform Backend     │   AWS Infrastructure    │
     │  (State +    │◄───────────────────────┤  (VPC, EC2/EKS/Lambda,  │
     │   Locking)   │                        │   RDS, S3, IAM, etc.)   │
     └──────────────┘                        └─────────────────────────┘
```

### 3.1 Recommended AWS Services

| Component | AWS Service | Purpose |
|-----------|-------------|---------|
| Version Control | GitHub / GitLab / AWS CodeCommit | Source code & Terraform configs |
| CI/CD | GitHub Actions (recommended) / GitLab CI / AWS CodePipeline | Pipeline orchestration |
| IaC | Terraform | Infrastructure provisioning |
| State Backend | Amazon S3 | Store `.tfstate` files |
| State Locking | Amazon DynamoDB | Prevent concurrent state corruption |
| Secrets | AWS Secrets Manager / GitHub Secrets | DB passwords, API keys, tokens |
| Compute | Amazon EC2 / Amazon ECS / Amazon EKS / AWS Lambda | Host application |
| Database | Amazon RDS / Amazon DynamoDB | Application data |
| Networking | Amazon VPC | Isolated network |
| Load Balancing | AWS ALB / NLB | Traffic distribution |
| Monitoring | Amazon CloudWatch | Logs, metrics, alarms |
| CI/CD Artifacts | Amazon S3 / GitHub Artifacts | Build outputs |

---

## 3.2 Architecture Diagrams

### 3.2.1 High-Level Architecture

```mermaid
flowchart TD
    subgraph Developer["Developer Workstation"]
        A[Write Code & Terraform] --> B[git push]
    end

    subgraph GitRepo["Git Repository (GitHub)"]
        B --> C[Pull Request]
        C --> D[Merge to Branch]
    end

    subgraph CICD["CI/CD Pipeline (GitHub Actions)"]
        D --> E[Lint & Validate]
        E --> F[Terraform Plan]
        F --> G[Terraform Apply]
        G --> H[Build Docker Image]
        H --> I[Push to ECR]
        I --> J[Deploy Application]
    end

    subgraph AWS["Amazon Web Services"]
        subgraph Backend["Terraform Backend"]
            K[S3 Bucket - State Storage]
            L[DynamoDB - State Locking]
        end

        subgraph Infrastructure["Provisioned Infrastructure"]
            M[VPC & Networking]
            N[EC2 / ECS / EKS / Lambda]
            O[RDS / DynamoDB]
            P[Application Load Balancer]
            Q[S3 Artifacts]
        end

        subgraph Secrets["Secrets Management"]
            R[AWS Secrets Manager]
        end

        subgraph Monitoring["Monitoring"]
            S[Amazon CloudWatch]
        end
    end

    G -.->|remote state| K
    G -.->|state locking| L
    J --> N
    N --> P
    N -.->|secrets| R
    N --> S
    H --> Q

    style Developer fill:#e1f5fe,stroke:#01579b
    style GitRepo fill:#fff3e0,stroke:#e65100
    style CICD fill:#e8f5e9,stroke:#1b5e20
    style AWS fill:#fce4ec,stroke:#880e4f
```

### 3.2.2 Terraform State Management Flow

```mermaid
flowchart LR
    subgraph CI["CI/CD Runner"]
        A[terraform init]
        B[terraform plan]
        C[terraform apply]
    end

    subgraph S3["Amazon S3 - State Bucket"]
        D[tfstate file<br/>versioned + encrypted]
    end

    subgraph DD["Amazon DynamoDB - Lock Table"]
        E[LockID<br/>prevents concurrent writes]
    end

    A -->|read/write state| D
    B -->|read state| D
    C -->|acquire lock| E
    C -->|write state| D
    C -->|release lock| E

    style CI fill:#e3f2fd,stroke:#1565c0
    style S3 fill:#fff8e1,stroke:#f9a825
    style DD fill:#ffebee,stroke:#c62828
```

### 3.2.3 Docker Build & Deploy Flow (Python Backend)

```mermaid
flowchart LR
    subgraph Local["Developer / CI Runner"]
        A[Dockerfile] --> B[docker build]
        B --> C[docker tag]
    end

    subgraph Registry["Amazon ECR<br/>Private Container Registry"]
        C -->|docker push| D[ci-cd-backend:latest]
    end

    subgraph AWS["AWS Infrastructure"]
        E[Terraform provisions<br/>EC2 / ECS / EKS]
        F[ALB Target Group<br/>health check: /health]
        G[Container pulls image<br/>from ECR]
    end

    D --> E
    E --> G
    G --> F

    style Local fill:#e1f5fe,stroke:#01579b
    style Registry fill:#fff3e0,stroke:#e65100
    style AWS fill:#fce4ec,stroke:#880e4f
```

---

## 4. Repository Structure

```
ci-cd-terraform-aws/
├── .github/
│   └── workflows/
│       ├── terraform-plan.yml          # PR: terraform plan
│       ├── terraform-apply.yml         # Main: terraform apply (dev)
│       ├── terraform-apply-prod.yml    # Prod: manual approval + apply
│       └── app-build-deploy.yml        # App: build, test, deploy container
├── terraform/
│   ├── modules/
│   │   ├── vpc/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   ├── ec2/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   ├── rds/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   └── s3/
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       └── outputs.tf
│   ├── environments/
│   │   ├── dev/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   ├── terraform.tfvars
│   │   │   └── backend.tf
│   │   ├── staging/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   ├── terraform.tfvars
│   │   │   └── backend.tf
│   │   └── prod/
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       ├── terraform.tfvars
│   │       └── backend.tf
│   └── backend/
│       ├── main.tf          # Bootstrap: creates S3 + DynamoDB
│       └── variables.tf
├── app/
│   ├── src/
│   ├── tests/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   └── README.md
├── scripts/
│   ├── validate-tf.sh
│   └── cleanup.sh
├── .gitignore
├── .terraform-docs.yml
├── Makefile
├── README.md
└── LICENSE
```

---

## 5. Technology Stack

| Layer | Tool / Version | Notes |
|-------|----------------|-------|
| IaC | Terraform ≥ 1.6 | HCL syntax |
| Provider | `hashicorp/aws` ≥ 5.0 | AWS provider |
| Backend | S3 + DynamoDB | Remote state with locking |
| CI/CD | GitHub Actions | Free tier for public repos |
| Container | Docker | App packaging |
| Registry | Amazon ECR | Private container registry |
| Secrets | AWS Secrets Manager | Rotatable secrets |
| Linting | `tflint`, `checkov`, `terraform-docs` | Static analysis |
| Formatting | `terraform fmt` | Code style |

---

## 6. CI/CD Pipeline Design

### 6.1 Pipeline Stages

```mermaid
flowchart LR
    subgraph Trigger["Trigger Events"]
        T1[git push to feature/*]
        T2[Pull Request opened]
        T3[git push to develop/staging/main]
    end

    subgraph Stage1["Stage 1: Lint"]
        L1[tflint<br/>static analysis]
    end

    subgraph Stage2["Stage 2: Validate"]
        L2[terraform fmt -check<br/>terraform validate]
    end

    subgraph Stage3["Stage 3: Plan"]
        L3[terraform plan<br/>preview changes]
    end

    subgraph Stage4["Stage 4: Apply"]
        L4[terraform apply<br/>provision infrastructure]
    end

    subgraph Stage5["Stage 5: Deploy App"]
        L5[docker build<br/>push to ECR<br/>deploy container]
    end

    T1 --> L1
    T2 --> L1
    T3 --> L1
    L1 --> L2
    L2 --> L3
    L3 --> L4
    L4 --> L5

    style Trigger fill:#f3e5f5,stroke:#7b1fa2
    style Stage1 fill:#e8f5e9,stroke:#2e7d32
    style Stage2 fill:#e8f5e9,stroke:#2e7d32
    style Stage3 fill:#fff3e0,stroke:#ef6c00
    style Stage4 fill:#ffebee,stroke:#c62828
    style Stage5 fill:#e1f5fe,stroke:#0277bd
```

### 6.2 Branch Strategy

| Branch | Trigger | Action |
|--------|---------|--------|
| `feature/*` | Pull Request | `terraform plan` only (no apply) |
| `develop` | Push | Apply to **dev** environment |
| `staging` | Push / PR | Apply to **staging** environment |
| `main` / `release/*` | Push / Manual approval | Apply to **prod** environment |

### 6.3 Environment Promotion Flow

```mermaid
flowchart TD
    A[Developer pushes<br/>to feature branch]
    B[Pull Request opened]
    C[terraform plan<br/>comment on PR]
    D[PR approved & merged<br/>to develop]
    E[CI/CD: terraform apply<br/>→ dev environment]
    F[App built, tested,<br/>deployed to dev]
    G[Promote to staging<br/>manual or auto]
    H[CI/CD: terraform apply<br/>→ staging environment]
    I[Promote to prod<br/>manual approval gate]
    J[CI/CD: terraform apply<br/>→ prod environment]
    K[Production deployment<br/>complete]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    H --> I
    I --> J
    J --> K

    style A fill:#e1f5fe,stroke:#01579b
    style B fill:#fff3e0,stroke:#e65100
    style C fill:#fff3e0,stroke:#e65100
    style D fill:#e8f5e9,stroke:#2e7d32
    style E fill:#e8f5e9,stroke:#2e7d32
    style F fill:#e8f5e9,stroke:#2e7d32
    style G fill:#fff3e0,stroke:#ef6c00
    style H fill:#e8f5e9,stroke:#2e7d32
    style I fill:#ffebee,stroke:#c62828
    style J fill:#ffebee,stroke:#c62828
    style K fill:#e8f5e9,stroke:#2e7d32
```

### 6.4 Rollback Flow

```mermaid
flowchart TD
    A[Deployment Failure<br/>detected]
    B{Rollback Type?}
    C[Infrastructure Rollback<br/>terraform apply previous plan]
    D[Application Rollback<br/>revert to previous image tag]
    E[State Rollback<br/>restore S3 versioned tfstate]
    F[Verify Health<br/>GET /health endpoint]
    G[Resume Normal<br/>Operations]

    A --> B
    B -->|Bad Terraform apply| C
    B -->|Bad app deployment| D
    B -->|Corrupted state| E
    C --> F
    D --> F
    E --> F
    F -->|Healthy| G
    F -->|Unhealthy| A

    style A fill:#ffebee,stroke:#c62828
    style B fill:#fff3e0,stroke:#ef6c00
    style C fill:#fff3e0,stroke:#ef6c00
    style D fill:#fff3e0,stroke:#ef6c00
    style E fill:#fff3e0,stroke:#ef6c00
    style F fill:#e8f5e9,stroke:#2e7d32
    style G fill:#e8f5e9,stroke:#2e7d32
```

---

## 7. Detailed Implementation Steps

### Phase 1: Prerequisites & Setup

| Step | Task | Owner | Est. Time |
|------|------|-------|-----------|
| 1.1 | Create AWS account / IAM user with programmatic access | Admin | 30 min |
| 1.2 | Install Terraform CLI locally | Developer | 15 min |
| 1.3 | Configure AWS CLI (`aws configure`) | Developer | 10 min |
| 1.4 | Create GitHub repository with branch protection | Developer | 20 min |
| 1.5 | Set up GitHub Secrets (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`) | Admin | 15 min |
| 1.6 | Bootstrap Terraform backend (S3 bucket + DynamoDB table) | Developer | 45 min |

### Phase 2: Terraform Modules

| Step | Task | Owner | Est. Time |
|------|------|-------|-----------|
| 2.1 | Create VPC module (public/private subnets, NAT, IGW) | Developer | 2 hrs |
| 2.2 | Create compute module (EC2 / ECS / EKS / Lambda) | Developer | 3 hrs |
| 2.3 | Create database module (RDS / DynamoDB) | Developer | 2 hrs |
| 2.4 | Create storage module (S3 buckets) | Developer | 1 hr |
| 2.5 | Create IAM module (roles, policies, least privilege) | Developer | 2 hrs |
| 2.6 | Add outputs for cross-module references | Developer | 1 hr |

### Phase 3: Environment Configurations

| Step | Task | Owner | Est. Time |
|------|------|-------|-----------|
| 3.1 | Configure `dev` environment (small instances, minimal AZs) | Developer | 1 hr |
| 3.2 | Configure `staging` environment (mirrors prod) | Developer | 1 hr |
| 3.3 | Configure `prod` environment (multi-AZ, auto-scaling) | Developer | 2 hrs |
| 3.4 | Set `terraform.tfvars` per environment | Developer | 30 min |

### Phase 4: CI/CD Pipeline (GitHub Actions)

| Step | Task | Owner | Est. Time |
|------|------|-------|-----------|
| 4.1 | Create `terraform-plan.yml` workflow | DevOps | 2 hrs |
| 4.2 | Create `terraform-apply.yml` workflow | DevOps | 2 hrs |
| 4.3 | Create `terraform-apply-prod.yml` with manual approval | DevOps | 2 hrs |
| 4.4 | Create `app-build-deploy.yml` (Docker build, ECR push, deploy) | DevOps | 3 hrs |
| 4.5 | Add `tflint` and `checkov` security scans | DevOps | 1.5 hrs |
| 4.6 | Add Slack / Email notifications | DevOps | 1 hr |

### Phase 5: Testing & Validation

| Step | Task | Owner | Est. Time |
|------|------|-------|-----------|
| 5.1 | Run `terraform validate` and `terraform fmt -check` | Developer | 30 min |
| 5.2 | Execute `terraform plan` in dev, review output | Developer | 1 hr |
| 5.3 | Execute `terraform apply` in dev, verify resources | Developer | 1 hr |
| 5.4 | Deploy sample app to dev, verify endpoint | Developer | 2 hrs |
| 5.5 | Test rollback (revert to previous state version) | Developer | 1 hr |
| 5.6 | Destroy dev environment to confirm clean teardown | Developer | 1 hr |

### Phase 6: Security & Compliance

| Step | Task | Owner | Est. Time |
|------|------|-------|-----------|
| 6.1 | Enable S3 bucket encryption (SSE-S3 or SSE-KMS) | DevOps | 30 min |
| 6.2 | Enable DynamoDB encryption at rest | DevOps | 30 min |
| 6.3 | Rotate AWS IAM access keys every 90 days | Admin | Ongoing |
| 6.4 | Store DB credentials in Secrets Manager, reference in Terraform | DevOps | 1 hr |
| 6.5 | Run `checkov` or `terrascan` for misconfigurations | DevOps | 1 hr |

---

## 8. Sample Terraform Configuration

### 8.1 Backend Bootstrap (`terraform/backend/main.tf`)

```hcl
terraform {
  backend "local" {}
}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "my-tf-state-bucket-unique-name"
  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name        = "terraform-state"
    Environment = "shared"
  }
}

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "terraform-lock-table"
    Environment = "shared"
  }
}
```

### 8.2 Environment Backend Config (`terraform/environments/dev/backend.tf`)

```hcl
terraform {
  backend "s3" {
    bucket         = "my-tf-state-bucket-unique-name"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}
```

### 8.3 GitHub Actions Workflow (`terraform-plan.yml`)

```yaml
name: Terraform Plan

on:
  pull_request:
    branches: [ main, develop ]
    paths:
      - 'terraform/**'

jobs:
  terraform-plan:
    runs-on: ubuntu-latest
    environment: dev
    permissions:
      contents: read
      pull-requests: write
    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3
        with:
          terraform_version: 1.6.0

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ secrets.AWS_ROLE_ARN }}
          aws-region: us-east-1

      - name: Terraform Init
        working-directory: ./terraform/environments/dev
        run: terraform init

      - name: Terraform Format
        working-directory: ./terraform/environments/dev
        run: terraform fmt -check

      - name: Terraform Validate
        working-directory: ./terraform/environments/dev
        run: terraform validate

      - name: Terraform Plan
        working-directory: ./terraform/environments/dev
        run: terraform plan -out=tfplan

      - name: Upload Plan Artifact
        uses: actions/upload-artifact@v4
        with:
          name: tfplan-dev
          path: ./terraform/environments/dev/tfplan
```

---

## 9. Security Checklist

- [ ] No hardcoded AWS credentials in `.tf` files
- [ ] Sensitive variables marked as `sensitive = true`
- [ ] Terraform state encrypted at rest (S3 SSE)
- [ ] State locking via DynamoDB
- [ ] IAM roles follow least-privilege principle
- [ ] Secrets stored in AWS Secrets Manager / GitHub Secrets
- [ ] VPC resources in private subnets where possible
- [ ] Security groups restrict ingress to required ports only
- [ ] `tflint` / `checkov` integrated into CI
- [ ] Branch protection rules enabled (require PR reviews)
- [ ] Access keys rotated regularly
- [ ] CloudWatch alarms for unauthorized API calls (CloudTrail)

---

## 10. Cost Estimation (AWS, us-east-1)

| Service | Dev (Monthly) | Prod (Monthly) | Notes |
|---------|---------------|----------------|-------|
| EC2 (t3.micro) | ~$8.50 | ~$34.00 | On-demand |
| RDS (db.t3.micro) | ~$15.00 | ~$60.00 | Single-AZ / Multi-AZ |
| S3 (state + artifacts) | ~$1.00 | ~$5.00 | Standard storage |
| DynamoDB (locks) | ~$1.00 | ~$5.00 | On-demand, low usage |
| NAT Gateway | ~$32.00 | ~$64.00 | Per AZ |
| ALB | ~$16.00 | ~$32.00 | Per hour + LCU |
| CloudWatch Logs | ~$2.00 | ~$10.00 | Ingestion + storage |
| **Estimated Total** | **~$75** | **~$210** | Excludes data transfer |

> **Tip:** Use Spot Instances, Reserved Instances, and delete unused resources to reduce costs. Set up AWS Budgets alerts.

---

## 11. Rollback & Disaster Recovery

| Scenario | Rollback Method |
|----------|-----------------|
| Bad Terraform apply | `terraform apply tfplan-previous` or revert Git commit + re-apply |
| Bad app deployment | Rollback Docker image tag in ECS/EKS/Lambda |
| Corrupted state | Restore from S3 versioning (state versioning enabled) |
| Account compromise | Rotate IAM keys, review CloudTrail, reapply known-good state |

### State Versioning

S3 versioning must be enabled on the state bucket. To rollback:

```bash
aws s3api list-object-versions --bucket my-tf-state-bucket --prefix dev/terraform.tfstate
aws s3api copy-object --bucket my-tf-state-bucket --copy-source my-tf-state-bucket/dev/terraform.tfstate?versionId=<ID> --key dev/terraform.tfstate
```

---

## 12. Maintenance & Operations

| Frequency | Task |
|-----------|------|
| Daily | Review CloudWatch alarms, pipeline failures |
| Weekly | Rotate credentials if not automated, review unused resources |
| Monthly | Update Terraform and provider versions, patch AMIs |
| Quarterly | Review IAM permissions, security group rules, cost optimization |
| Annually | Disaster recovery drill, architecture review |

---

## 13. Timeline (12-Week Internship)

| Week | Milestone |
|------|-----------|
| 1 | AWS account setup, IAM, Terraform install, repo creation |
| 2 | Backend bootstrap (S3 + DynamoDB), VPC module |
| 3 | Compute module, RDS module, IAM module |
| 4 | Dev environment config, first `terraform apply` |
| 5 | GitHub Actions pipeline (plan + apply for dev) |
| 6 | App containerization, Dockerfile, ECR setup |
| 7 | App build-deploy pipeline, end-to-end test in dev |
| 8 | Staging environment, promotion flow |
| 9 | Prod environment, manual approval gate |
| 10 | Security scanning (tflint, checkov), secrets management |
| 11 | Rollback testing, documentation, cleanup |
| 12 | Final presentation, handoff, project closeout |

---

## 14. Risks & Mitigations

| Risk | Impact | Likelihood | Mitigation |
|------|--------|------------|------------|
| State file corruption | High | Low | S3 versioning + DynamoDB locking |
| Accidental prod destroy | Critical | Low | Branch protection, manual approval, `prevent_destroy` |
| Credential leak | Critical | Low | No hardcoded secrets, use Secrets Manager, rotate keys |
| Cost overrun | Medium | Medium | AWS Budgets, tag resources, delete after demo |
| Terraform provider breaking change | Medium | Low | Pin provider versions, test upgrades in dev |

---

## 15. Deliverables

1. GitHub repository with Terraform modules + CI/CD workflows
2. README.md with setup and usage instructions
3. Working dev environment deployed on AWS
4. Pipeline logs showing plan → apply → app deploy
5. Security scan reports (tflint / checkov)
6. Rollback demonstration
7. Project presentation slides

---

## 16. Appendix: Useful Commands

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Check formatting
terraform fmt -check

# Plan changes
terraform plan -out=tfplan

# Apply changes
terraform apply tfplan

# Destroy resources
terraform destroy

# Import existing resource
terraform import aws_instance.example i-0123456789

# List state resources
terraform state list

# Show state
terraform state show aws_instance.example

# Force unlock state (if lock stuck)
terraform force-LOCKID
```

---

## 17. References

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Backend S3](https://developer.hashicorp.com/terraform/language/backend/s3)
- [GitHub Actions AWS Credentials](https://github.com/aws-actions/configure-aws-credentials)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)
- [HashiCorp Terraform Best Practices](https://developer.hashicorp.com/terraform/tutorials/aws/get-started)

---

*End of Plan. This document should be reviewed and updated as the project progresses.*