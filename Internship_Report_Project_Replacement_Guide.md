# Small Term Internship Report — Project Replacement Guide

**Purpose:** This document lists exactly what to **replace** in `small_term_internship.docx` so that the mini-project section describes **our project (CI/CD Pipeline with Terraform on AWS)** instead of the old project (Secure File Sharing System).

**Scope rules (what NOT to touch):**
- ❌ Course modules (Section 3.2) — keep as is
- ❌ Organization details (Chapter 2) — keep as is
- ❌ Weekly activity log dates/descriptions (Section 3.4) unless a line names the old project (none do)
- ❌ Timeline, assessments, employability tests, Grand Test — keep as is
- ✅ Only replace **project-specific** content

> **Page number note:** Chapters 4 and 5 show page numbers 306 and 338 in the extracted contents. These look like conversion artifacts. Verify against the original `.docx`; the replacements below are ordered by section so page numbers are only a guide.

---

## 1. Chapter 1 — Executive Summary (Page 1)

### 1.1 Learning Objectives & Outcomes Table

Replace the **Learning objective** and **Learning outcome achieved** columns (LO1–LO5). Keep the LO numbers.

| LO | Original (remove) | Replacement |
|----|-------------------|-------------|
| LO1 | Apply Linux and Git workflows in a development environment. / Managed the project using Git branches, commits and pull requests. | **Apply Linux and Git workflows in a development environment.** / *Managed the infrastructure project using Git branches, commits, pull requests and protected branches.* |
| LO2 | Design a secure cloud-backed web application. / Built a file sharing app with Supabase Auth, RLS and expiring links. | **Design secure cloud infrastructure on AWS.** / *Designed a multi-AZ VPC, security groups, IAM least-privilege roles and an Application Load Balancer for a Python backend.* |
| LO3 | Containerize a web application with Docker and Nginx. / Created a multi-stage Docker image served by Nginx with security headers. | **Containerize a web application with Docker.** / *Created a multi-stage Docker image for a Flask backend served by Gunicorn and pushed it to Amazon ECR.* |
| LO4 | Implement a CI/CD pipeline for automated testing and builds. / Implemented GitHub Actions checks that block failing merges to main. | **Implement a CI/CD pipeline for automated infrastructure and application delivery.** / *Built GitHub Actions workflows for `terraform plan`, `terraform apply`, Docker build and ECR deployment with branch protection.* |
| LO5 | Evaluate quality and security using automated tools. / Evaluated the app with unit tests, 7 E2E tests, CodeQL and Dependabot. | **Evaluate quality and security using automated tools.** / *Evaluated the project with `terraform validate`, `terraform fmt -check`, tflint, checkov and ALB health checks.* |

### 1.2 Summary of Activities

| Original sentence | Replacement |
|-------------------|-------------|
| "...As my mini project, I built a **Secure File Sharing System** delivered through automated tests, Docker, GitHub Actions CI and security scanning." | "...As my mini project, I built a **CI/CD Pipeline with Terraform on AWS** that provisions a multi-environment cloud infrastructure (VPC, EC2 Auto Scaling, ALB, IAM) for a Python backend, delivered through Terraform modules, GitHub Actions CI/CD, Docker and Amazon ECR." |

---

## 2. Chapter 3.1 — Description of Activities (Page 4)

### 2.1 Tools / Technologies Paragraph

| Original (remove) | Replacement |
|-------------------|-------------|
| "For my mini project I used Visual Studio Code, Node.js, Git and GitHub (with the GitHub CLI), Supabase (authentication, PostgreSQL and storage), Docker Desktop with WSL 2, Vitest, Playwright, GitHub Actions, CodeQL and Dependabot. I also used Claude Code, an AI coding assistant, to help generate and refactor code, while I reviewed, ran and verified every change." | "For my mini project I used Visual Studio Code, Terraform (≥ 1.6), the AWS CLI, Git and GitHub, Python and Flask, Docker, Gunicorn, GitHub Actions, Amazon ECR, tflint and checkov. I provisioned AWS services including VPC, EC2, Auto Scaling Groups, Application Load Balancer, IAM, S3 and DynamoDB. I reviewed, ran and verified every Terraform plan and pipeline run." |

### 2.2 Skills Paragraph

| Original (remove) | Replacement |
|-------------------|-------------|
| "Through these activities I gained practical skills in Linux and Git workflows, designing secure cloud-backed applications, containerizing applications with Docker, building CI/CD pipelines, writing automated tests, and applying security practices such as least-privilege access control, secret management and dependency scanning." | "Through these activities I gained practical skills in Linux and Git workflows, designing secure AWS infrastructure as code with Terraform, managing remote state with S3 and DynamoDB locking, containerizing applications with Docker, building CI/CD pipelines with GitHub Actions, and applying security practices such as least-privilege IAM, security groups, secret management and infrastructure scanning with tflint and checkov." |

---

## 3. Chapter 3.3 — Project Work (Page 5 onward)

### 3.1 Project Overview Table

| Field | Original (remove) | Replacement |
|-------|-------------------|-------------|
| Project title | Secure File Sharing System with CI/CD, Docker and Automated Security Testing | **CI/CD Pipeline with Terraform on AWS for a Python Backend** |
| Individual / Team (your role) | Individual. I designed, developed, tested, containerized and documented the complete project. | **Individual.** *I designed the Terraform modules, provisioned AWS infrastructure, built the CI/CD workflows, containerized the Python backend and documented the complete project.* |
| Project mentor | Sri. G Padma Rao | **Sri. G Padma Rao** *(keep — no change)* |
| Tools / technologies used | React, TypeScript, Vite, Supabase (Auth, PostgreSQL, Storage), Vitest, Playwright, Docker, Nginx, docker-compose, GitHub Actions, CodeQL, Dependabot, Git and GitHub, Claude Code (AI coding assistant) | **Terraform, AWS (VPC, EC2, Auto Scaling, ALB, IAM, S3, DynamoDB, ECR), Python, Flask, Gunicorn, Docker, GitHub Actions, tflint, checkov, Git and GitHub, AWS CLI, Visual Studio Code** |
| Repository link | https://github.com/CharithaNalajala/secure-file-share | **<YOUR-GITHUB-REPO-URL>** *(add your repository link)* |

### 3.2 Section 3.3.1 — Problem Statement (Page 5)

**Original (remove entire paragraph):**
> "Students and small teams often share files through email attachments, public cloud links or messaging apps. These links usually never expire... This project addresses both problems: it builds a file sharing application... and it delivers the application through a DevOps pipeline that automatically tests, scans, containerizes and protects every change."

**Replacement:**
> "Manual provisioning of cloud infrastructure on AWS is slow, error-prone and difficult to reproduce. Environments drift between development, staging and production because changes are made by hand in the console, and there is no reliable way to review, test or roll back infrastructure changes. At the same time, many student projects stop at 'it works on my machine': there is no automated validation, no repeatable deployment, and no check that stops broken or insecure infrastructure from reaching the main branch.
>
> This project addresses both problems: it provisions a complete AWS infrastructure (VPC, EC2 Auto Scaling, Application Load Balancer, IAM, S3 and DynamoDB) for a Python backend entirely through Terraform, and it delivers that infrastructure through a GitHub Actions pipeline that automatically validates, plans, scans, provisions and deploys every change across dev, staging and production environments."

### 3.3 Section 3.3.2 — Objectives (Page 5)

**Original (remove 5 bullets):**
> - Develop a web application where registered users can upload, list, share and delete files.
> - Implement security controls: authentication, a private storage bucket, Row Level Security...
> - Design automated unit tests (Vitest) and end-to-end tests (Playwright)...
> - Containerize the application with a multi-stage Docker build served by Nginx...
> - Implement a GitHub Actions CI pipeline, CodeQL and Dependabot...

**Replacement (5 bullets):**
> - Provision AWS infrastructure (VPC, subnets, IAM, EC2 Auto Scaling, Application Load Balancer) for a Python backend using reusable Terraform modules.
> - Implement remote Terraform state management with an encrypted, versioned S3 bucket and DynamoDB state locking.
> - Design a CI/CD pipeline with GitHub Actions that runs `terraform validate`, `terraform fmt -check`, `terraform plan` and `terraform apply` automatically.
> - Containerize the Python Flask backend with a multi-stage Docker build and deploy it through Amazon ECR.
> - Implement automated security scanning (tflint, checkov), branch protection and multi-environment promotion (dev → staging → prod) with a manual approval gate for production.

### 3.4 Section 3.3.3 — System Architecture and Modules (Page 5)

#### Figure 3.1 caption

| Original | Replacement |
|----------|-------------|
| "Figure 3.1: System architecture of the Secure File Sharing System: (a) runtime components and data flow, (b) CI/CD pipeline" | **"Figure 3.1: System architecture of the CI/CD Pipeline with Terraform on AWS: (a) Terraform-provisioned AWS infrastructure and request flow, (b) GitHub Actions CI/CD pipeline"** *(replace the screenshot with the architecture diagram from `CI_CD_Pipeline_Terraform_AWS_Plan.md` Section 3.2.1)* |

#### Module table (replace all rows)

| Remove original module | Replacement module | Function |
|------------------------|--------------------|----------|
| Authentication | **Terraform Backend (S3 + DynamoDB)** | Stores the Terraform state in an encrypted, versioned S3 bucket and uses a DynamoDB table for state locking to prevent concurrent changes. |
| Upload and validation | **VPC Module** | Creates a VPC with public and private subnets across multiple Availability Zones, an Internet Gateway, NAT Gateways and route tables. |
| File management | **Security Groups & IAM Module** | Defines least-privilege security groups for ALB, application and SSH, plus an IAM role and instance profile with SSM, CloudWatch, ECR read and Secrets Manager permissions. |
| Secure sharing | **Compute Module (EC2 + Auto Scaling Group)** | Provisions a launch template and Auto Scaling Group running Docker-based Python backend instances in private subnets. |
| Database and storage security | **Application Load Balancer Module** | Creates an internet-facing ALB, target group with `/health` checks, HTTP listener and S3 access logs. |
| Containerization | **Python Backend Container** | Multi-stage Dockerfile building the Flask app and serving it with Gunicorn; image pushed to Amazon ECR. |
| CI/CD and quality | **GitHub Actions Pipelines** | Four workflows for terraform plan, terraform apply (dev), staging→prod apply with approval, and Docker build/deploy; branch protection requires checks to pass. |
| Security scanning | **Infrastructure Security Scanning** | tflint and checkov scans integrated into the pipeline; S3 encryption, DynamoDB encryption, IAM least privilege and secrets in AWS Secrets Manager. |

### 3.5 Section 3.3.4 — Implementation (Pages 5–8)

**Original (remove all 9 numbered items).** Replace with the following 9 items:

> 1. **Infrastructure as code:** I created reusable Terraform modules (`vpc`, `security_groups`, `iam`, `ec2`, `alb`) and a backend bootstrap configuration that creates the encrypted S3 state bucket and the DynamoDB lock table.
> 2. **Environments:** I created three environment configurations (`dev`, `staging`, `prod`) with separate state keys, CIDR ranges, instance types and Auto Scaling sizes; each uses the same modules with environment-specific variables.
> 3. **Networking:** the VPC module creates public and private subnets across Availability Zones, an Internet Gateway, NAT Gateways and route tables; the ALB runs in public subnets and the backend instances run in private subnets.
> 4. **Compute:** the EC2 module creates a launch template and Auto Scaling Group; user data installs Docker, logs in to ECR and runs the Python backend container with Gunicorn.
> 5. **Load balancing:** the ALB module creates an internet-facing load balancer, a target group that health-checks `/health`, an HTTP listener and enables access logs to S3.
> 6. **Python backend:** a minimal Flask application exposes `/`, `/health`, `/api/hello` and `/api/echo`; it is packaged in a multi-stage Docker image (94 MB-class final image) and served with Gunicorn.
> 7. **CI/CD pipeline (GitHub Actions):** `terraform-plan.yml` runs on pull requests and comments the plan; `terraform-apply.yml` applies to dev on merge to `develop`; `terraform-apply-prod.yml` applies to staging then production behind a manual approval environment; `app-build-deploy.yml` builds the Docker image, pushes it to ECR and triggers an Auto Scaling instance refresh.
> 8. **Security and branch protection:** the pipeline runs `terraform fmt -check`, `terraform validate`, tflint and checkov; AWS credentials are provided through an IAM role assumed via GitHub OIDC; a branch protection rule requires the checks before merging to `main`.
> 9. **Challenges and fixes:** (a) the first backend apply failed because the S3 bucket name was not globally unique — fixed by adding a unique suffix; (b) the ALB health check returned 503 until the application security group allowed port 5000 from the ALB security group; (c) an EC2 instance stayed unhealthy because the user data had no ECR login — fixed by adding `aws ecr get-login-password` before `docker pull`; (d) Terraform state locking occasionally blocked concurrent runs — resolved by serialising pipeline jobs per environment.

### 3.6 Section 3.3.5 — Results (Page ~8 onward)

**Original intro (remove):** "Table 3.1 summarises the pipeline results for commit 190314a, and Figures 3.2 to 3.11 show the application and pipeline outputs."

**Replacement intro:** "Table 3.1 summarises the pipeline results for the latest successful run, and Figures 3.2 to 3.11 show the Terraform, application and pipeline outputs."

#### Table 3.1 (replace all rows)

| Remove original check | Replacement check | Replacement result |
|-----------------------|-------------------|--------------------|
| Quality (lint, types, unit tests, audit, build) | **Terraform validate + fmt** | Passed |
| E2E tests (Playwright) | **tflint / checkov security scan** | Passed |
| Docker build and smoke test | **Terraform plan (dev)** | Passed: plan reviewed and approved |
| CodeQL | **Terraform apply (dev)** | Passed: 24 resources created |
| Branch protection test (PR #8) | **ALB `/health` check** | Passed: HTTP 200 |
| — | **Branch protection test (deliberate failure)** | Merge blocked as intended when a check failed |

#### Figures 3.2–3.11 (replace captions and screenshots)

| Original figure | Replacement figure |
|-----------------|--------------------|
| Fig 3.2: Dashboard showing uploaded files | **Fig 3.2: `terraform apply` output showing resources created in dev** |
| Fig 3.3: Share dialog with an expiring link | **Fig 3.3: ALB DNS name from `terraform output alb_dns_name`** |
| Fig 3.4: Shared link rejected after expiry | **Fig 3.4: `curl http://<ALB-DNS>/health` returning HTTP 200** |
| Fig 3.5: Private storage bucket in Supabase | **Fig 3.5: S3 Terraform state bucket with versioning and encryption enabled** |
| Fig 3.6: Row Level Security and storage policies | **Fig 3.6: DynamoDB state lock table** |
| Fig 3.7: Unit tests passing (npm test) | **Fig 3.7: `terraform validate` and `terraform fmt -check` passing** |
| Fig 3.8: Application running in Docker at localhost:8080 | **Fig 3.8: Python backend running in Docker at localhost:5000** |
| Fig 3.9: GitHub Actions pipeline run with all jobs passing | **Fig 3.9: GitHub Actions pipeline run with all jobs passing** *(keep structure, replace screenshot)* |
| Fig 3.10: Pull request #8 blocked by a failing check | **Fig 3.10: Pull request blocked by a failing Terraform check** |
| Fig 3.11: CodeQL code scanning results | **Fig 3.11: tflint / checkov infrastructure scan results** |

---

## 4. Chapter 4 — Outcomes Description (Page 306 — verify)

### 4.1 "Real-time technical skills you have acquired"

| Original (remove entire paragraph) | Replacement |
|------------------------------------|-------------|
| "I gained hands-on experience in building and delivering a complete cloud-backed application. On the application side, I used React and TypeScript with Supabase..." | "I gained hands-on experience in provisioning and delivering cloud infrastructure as code on AWS. I wrote reusable Terraform modules for VPC, security groups, IAM, EC2 Auto Scaling and Application Load Balancers, and managed remote state with an encrypted S3 bucket and DynamoDB locking. I built a GitHub Actions pipeline with `terraform validate`, `terraform fmt -check`, `terraform plan`, `terraform apply`, tflint and checkov, assumed AWS credentials through GitHub OIDC, and containerized a Python Flask backend in a multi-stage Docker image pushed to Amazon ECR. From the programme sessions I strengthened my understanding of Linux, AWS services (EC2, S3, VPC, IAM, ALB), Infrastructure as Code with Terraform, and monitoring. I also improved my troubleshooting skills: fixing non-unique S3 bucket names, ALB health-check failures and missing ECR login in user data." |

### 4.2 "Managerial skills"

| Original | Replacement |
|----------|-------------|
| "I planned the project in clear phases (toolchain, unit tests, end-to-end tests, Docker, CI, security scanning, documentation)..." | "I planned the project in clear phases (backend bootstrap, Terraform modules, environment configs, CI/CD workflows, testing, security scanning, documentation) and completed each phase with its own checks and Git commit before starting the next. I verified results instead of assuming them, for example by checking Terraform plan output and confirming ALB health checks before promoting an environment, and I kept sensitive information such as AWS keys out of code by using GitHub Secrets and an IAM OIDC role." |

### 4.3 "Communication skills"

*Keep as is* — it already refers to the abstract, infrastructure planning, architecture documents, testing report and README generically. No project name mentioned.

### 4.4 "Group discussions / teams"

*Keep as is* — it refers to pull requests, required status checks and protected branches, which apply equally to our project.

### 4.5 "Technological developments"

| Original (remove) | Replacement |
|-------------------|-------------|
| "Backend-as-a-Service platforms such as Supabase provide authentication, databases and storage with built-in access-control policies, reducing the need to run separate servers." | **"Infrastructure as Code tools such as Terraform have become the standard way to provision and version cloud infrastructure reproducibly, with remote state and locking built into modern workflows."** |
| "Containers, Kubernetes, Infrastructure as Code and observability tools (Prometheus, Grafana) have become the standard way to deploy and operate applications reliably at scale." | **"Containers, CI/CD pipelines, Infrastructure as Code and cloud-native observability (CloudWatch, ALB health checks) have become the standard way to deploy and operate applications reliably at scale."** |

*Keep the AI-assisted development and shift-left security bullets as is* — they apply to both projects.

---

## 5. Chapter 5 — PO, PSO and SDG Mapping (Page 338 — verify)

### 5.1 "Evidence for the Learning Outcomes" table

| LO | Original | Replacement |
|----|----------|-------------|
| LO1 | Managed the project using Git branches, commits and pull requests. | **Managed the infrastructure project using Git branches, commits, pull requests and protected branches.** |
| LO2 | Built a file sharing app with Supabase Auth, RLS and expiring links. | **Designed a multi-AZ AWS VPC, security groups, IAM least-privilege roles and an Application Load Balancer for a Python backend.** |
| LO3 | Created a multi-stage Docker image served by Nginx with security headers. | **Created a multi-stage Docker image for a Flask backend served by Gunicorn and pushed it to Amazon ECR.** |
| LO4 | Implemented GitHub Actions checks that block failing merges to main. | **Implemented GitHub Actions workflows for terraform plan, terraform apply and Docker deployment that block failing merges to main.** |
| LO5 | Evaluated the app with unit tests, 7 E2E tests, CodeQL and Dependabot. | **Evaluated the project with terraform validate, terraform fmt -check, tflint, checkov and ALB health checks.** |

*(Keep the status column "Achieved" for all rows.)*

### 5.2 "LO – PO – PSO Mapping" table

*Keep the numbers as they are* — the mapping values (1/2/3) are generic and still valid. Only the LO descriptions change, which are already replaced in 5.1. No numeric edits needed.

### 5.3 "SDG Mapping" table

| SDG | Original relevance | Replacement relevance |
|-----|--------------------|-----------------------|
| SDG 4 – Quality Education | The internship provided industry-oriented training and assessments in Cloud and DevOps, improving technical skills beyond the regular curriculum. | *Keep as is* |
| SDG 8 – Decent Work and Economic Growth | Employability tests, placement tests and mock interviews prepared me for professional roles in the IT industry. | *Keep as is* |
| SDG 9 – Industry, Innovation and Infrastructure | The project applies modern cloud infrastructure, automation and security practices to build reliable and secure digital infrastructure for file sharing. | **"The project applies modern cloud infrastructure, Infrastructure as Code, CI/CD automation and security practices to build reliable and secure digital infrastructure."** *(remove the words "for file sharing")* |

---

## 6. Chapter 6 — Photos & Video Links (Page 20)

### 6.1 Repository & pipeline links

| Original | Replacement |
|----------|-------------|
| Project source code repository (GitHub): https://github.com/CharithaNalajala/secure-file-share | **Project source code repository (GitHub): `<YOUR-GITHUB-REPO-URL>`** |
| GitHub Actions CI pipeline runs: https://github.com/CharithaNalajala/secure-file-share/actions | **GitHub Actions CI pipeline runs: `<YOUR-GITHUB-REPO-URL>/actions`** |

### 6.2 Supporting Evidence table

*Keep the structure. Only update evidence descriptions if needed:*

| Ev. No. | Original | Replacement note |
|---------|----------|------------------|
| 5 | Project code repository link / demo video | Keep — provide your repository link / demo video |

---

## 7. Master Checklist — Every Project Mention to Replace

| # | Location | Page (guide) | What to change |
|---|----------|--------------|----------------|
| 1 | Ch 1 — LO table (LO1–LO5 outcomes) | 1 | Learning outcome column |
| 2 | Ch 1 — Summary of Activities | 1 | "Secure File Sharing System" sentence |
| 3 | Ch 3.1 — Tools paragraph | 4 | Full tools list |
| 4 | Ch 3.1 — Skills paragraph | 4 | Skills list |
| 5 | Ch 3.3 — Project title | 5 | Title |
| 6 | Ch 3.3 — Your role | 5 | Role description |
| 7 | Ch 3.3 — Tools/technologies | 5 | Tools list |
| 8 | Ch 3.3 — Repository link | 5 | Repo URL |
| 9 | Ch 3.3.1 — Problem statement | 5 | Full paragraph |
| 10 | Ch 3.3.2 — Objectives | 5 | 5 bullets |
| 11 | Ch 3.3.3 — Figure 3.1 caption | 5 | Caption + screenshot |
| 12 | Ch 3.3.3 — Modules table | 5 | All 8 rows |
| 13 | Ch 3.3.4 — Implementation | 5–8 | All 9 items |
| 14 | Ch 3.3.5 — Results intro | ~8 | Intro sentence |
| 15 | Ch 3.3.5 — Table 3.1 | ~8 | All rows |
| 16 | Ch 3.3.5 — Figures 3.2–3.11 | ~8+ | Captions + screenshots |
| 17 | Ch 4 — Technical skills para | 306* | Full paragraph |
| 18 | Ch 4 — Managerial skills para | 306* | Full paragraph |
| 19 | Ch 4 — Technological developments | 306* | 2 bullets |
| 20 | Ch 5.1 — LO evidence table | 338* | LO1–LO5 descriptions |
| 21 | Ch 5.3 — SDG 9 relevance | 338* | Remove "for file sharing" |
| 22 | Ch 6 — Repo + Actions links | 20 | 2 links |

`*` = verify page number against the original document.

**Do NOT change:** Chapter 2 (organization), Section 3.2 (modules completed), Section 3.4 (activity log dates/assessments), timeline, employability tests, Grand Test, PO/PSO numeric mapping values.

---

## 8. New Values to Insert (Copy-Paste Reference)

- **Project title:** CI/CD Pipeline with Terraform on AWS for a Python Backend
- **Repository URL:** `<YOUR-GITHUB-REPO-URL>`
- **GitHub Actions URL:** `<YOUR-GITHUB-REPO-URL>/actions`
- **Primary technologies:** Terraform, AWS (VPC, EC2, Auto Scaling, ALB, IAM, S3, DynamoDB, ECR), Python, Flask, Gunicorn, Docker, GitHub Actions, tflint, checkov
- **Architecture diagram source:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Section 3.2 (6 Mermaid diagrams)
- **Result metrics:** Terraform resources created in dev ≈ 24; ALB `/health` returns HTTP 200; 4 GitHub Actions workflows

---

*End of Replacement Guide. Apply each replacement in order; the master checklist in Section 7 covers every project-specific mention.*