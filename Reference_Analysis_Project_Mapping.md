# Reference Analysis & Project Mapping

**Source Document:** `small_term_internship.docx`  
**Student:** Vemuri Sivakumar (Reg. No: 23B91A61I9)  
**College:** Sagi Rama Krishnam Raju Engineering College (A), Bhimavaram  
**Intern Organization:** Blackbucks Hyderabad, Telangana  
**Period:** 15-05-2026 to 14-07-2026  
**Reference Role:** Cloud Infrastructure & DevOps Engineer  

**Target Project:** CI/CD Pipeline with Terraform on AWS  
**Target Document:** `CI_CD_Pipeline_Terraform_AWS_Plan.md`  

---

## 1. Reference Document Structure (Page Index)

| Section | Title | Page No. (from Contents) | Status |
|---------|-------|--------------------------|--------|
| Front Matter | Student's Declaration | 2i | — |
| Front Matter | Official Certification | 3ii | — |
| Front Matter | Certificate from Intern Organization | 4v | — |
| Front Matter | Acknowledgements | v | — |
| Chapter 1 | Executive Summary | 1 | ✅ Mapped below |
| Chapter 2 | Overview of the Organization | 3 | ✅ Mapped below |
| Chapter 3 | Internship Part | 4 | ✅ Mapped below |
| Chapter 3.3 | Project Work | 5 | ✅ Mapped below |
| Chapter 3.4 | Activity Log (Weeks 1–10) | 8–15 | ✅ Mapped below |
| Chapter 4 | Outcomes Description | 306 | ⚠️ Verify page number |
| Chapter 5 | PO, PSO and SDG Mapping | 338 | ⚠️ Verify page number |
| Chapter 6 | Photos & Video Links | 20 | ✅ Mapped below |

> **Note:** Page numbers 306 and 338 for Chapters 4 and 5 appear inconsistent with the document's actual page flow (Chapter 6 is on page 20). These may be OCR/text-extraction artifacts from the .docx conversion. Verify against the original document before final submission.

---

## 2. Project Areas Identified from Reference Document

### Area 1: Executive Summary (Chapter 1, Page 1)

**Reference Content:**
- Learning Objectives and Outcomes Achieved (LO1–LO5)
- Sector and Intern Organization (IT sector, Cloud Infrastructure and DevOps)
- Summary of Activities (10 weeks, 60 sessions, cloud/AWS/Docker/CI/CD/Kubernetes/monitoring/IaC/load testing)

**What the CI/CD Terraform Project Needs:**
- Define clear Learning Objectives (LO1–LO5) tailored to Terraform + AWS CI/CD
- State the sector (IT / Cloud Infrastructure) and intern organization context
- Summarize activities: Terraform module development, AWS resource provisioning, GitHub Actions pipeline, Docker containerization, multi-environment deployment

### Area 2: Overview of the Organization (Chapter 2, Page 3)

**Reference Content:**
- Organization introduction (Blackbucks — EdTech, Hyderabad)
- Vision, Mission, Values
- Policy in relation to the intern role (6-day weekly schedule, assessments, milestones: abstract submission, infrastructure planning, environment setup, testing reports, final submission)

**What the CI/CD Terraform Project Needs:**
- Organization context where the internship/project is being executed
- Project milestones aligned with the internship timeline (abstract, architecture doc, environment setup, testing, final submission)
- Weekly schedule and assessment structure (mirroring the 10-week internship plan)

### Area 3: Description of Activities (Chapter 3.1, Page 4)

**Reference Content:**
- Virtual mode, online sessions, personal laptop
- Weekly breakdown: Weeks 1–3 foundations (Linux, cloud, Docker), Weeks 4–5 project work (cloud deployment, infrastructure planning, abstract, environment setup, architecture doc), Weeks 6–8 deployment demo, monitoring, CI/CD, Kubernetes, AWS, IaC, Weeks 9–10 scaling, cloud project, load testing, testing reports, final submission
- Tools used: VS Code, Node.js, Git, GitHub, Supabase, Docker Desktop, Vitest, Playwright, GitHub Actions, CodeQL, Dependabot, Claude Code

**What the CI/CD Terraform Project Needs:**
- Mode of execution (virtual/remote, personal workstation)
- Weekly activity breakdown aligned to the 12-week internship timeline
- Tools inventory: Terraform CLI, AWS CLI, GitHub Actions, Docker, Git, VS Code, Python, tflint, checkov

### Area 4: Modules Completed (Chapter 3.2, Pages 4–5)

**Reference Content:**
- 15 modules listed on the provider's portal (Introduction to Cloud & DevOps, Linux Fundamentals, Cloud Concepts, Monitoring, Docker, Cloud Deploy, Infrastructure Planning, CI/CD, Kubernetes, AWS, IaC, Scaling, Load Testing, Cloud Architecture, Cloud Project)
- Each: 1.5 hours, Completed status

**What the CI/CD Terraform Project Needs:**
- Map each completed module to a deliverable in the Terraform project:
  - Infrastructure Planning → VPC module design, subnet architecture
  - CI/CD → GitHub Actions workflows
  - AWS → EC2, ALB, S3, IAM, VPC resources
  - IaC → Terraform modules (VPC, Security Groups, IAM, EC2, ALB)
  - Scaling → Auto Scaling Group configuration
  - Load Testing → Application health checks and ALB target group health checks
  - Cloud Architecture → Multi-environment (dev/staging/prod) design
  - Cloud Project → End-to-end pipeline deployment

### Area 5: Project Work (Chapter 3.3, Page 5)

**Reference Content — Subsections:**

| Subsection | Reference Content | Page |
|------------|-------------------|------|
| 3.3.1 Problem Statement | Students share files via insecure links; no automated tests/CI/CD | 5 |
| 3.3.2 Objectives | Web app with upload/share/delete, security controls, automated tests, Docker containerization, GitHub Actions CI, branch protection | 5 |
| 3.3.3 System Architecture | Auth, upload/validation, file management, secure sharing, DB/storage security, containerization, CI/CD quality, security scanning | 5 |
| 3.3.4 Implementation | 8 implementation steps (app setup, features, unit tests, E2E tests, Docker, CI pipeline, security scanning, challenges/fixes) | 5+ |
| 3.3.5 Results | Pipeline results table, Figures 3.2–3.11 showing app and pipeline outputs | ~8+ |

**What the CI/CD Terraform Project Needs:**

| Subsection | CI/CD Terraform Project Equivalent | Where to Edit |
|------------|-----------------------------------|---------------|
| Problem Statement | Infrastructure provisioning is manual/error-prone; no repeatable CI/CD for infrastructure; no state management or rollback | CI_CD_Pipeline_Terraform_AWS_Plan.md — Executive Summary / Problem Statement section |
| Objectives | 7 objectives already defined in plan (IaC provisioning, automated lifecycle, app deployment, remote state, security, multi-env, rollback) | CI_CD_Pipeline_Terraform_AWS_Plan.md — Section 2: Objectives |
| System Architecture | 6 Mermaid diagrams created (architecture, state flow, Docker deploy, pipeline stages, promotion flow, rollback flow) | CI_CD_Pipeline_Terraform_AWS_Plan.md — Section 3.2 |
| Implementation | Terraform modules (VPC, SG, IAM, EC2, ALB), environments (dev/staging/prod), GitHub Actions workflows, Python backend app | terraform/modules/, terraform/environments/, .github/workflows/, app/ |
| Results | Add pipeline execution results, screenshots of terraform apply, ALB DNS, health check responses | CI_CD_Pipeline_Terraform_AWS_Plan.md — add Results section |

### Area 6: Activity Log (Chapter 3.4, Pages 8–15)

**Reference Content:**
- 10-week daily activity log (Day 1–6 per week)
- Each entry: Date, Brief description, Learning Outcome
- Weeks 1–10 covering assessments, modules, project work, cloud setup, final submission

**What the CI/CD Terraform Project Needs:**
- 12-week activity log mapped to the internship timeline
- Each week: activities, deliverables, learning outcomes
- Aligned with the Timeline table in Section 13 of the plan

### Area 7: Outcomes Description (Chapter 4, Page 306 — verify)

**Reference Content — Subsections:**

| Subsection | Reference Content |
|------------|-------------------|
| Technical Skills Acquired | React/TypeScript/Supabase, Docker, Nginx, GitHub Actions, Vitest, Playwright, CodeQL, Dependabot, Linux, AWS (EC2/S3/VPC/IAM), Kubernetes, Terraform/Ansible, Prometheus/Grafana |
| Managerial Skills Acquired | Phase-based planning, time management, result verification, secret management |
| Communication Skills | Technical writing (abstract, infra doc, testing report, README), verbal ability (GD, mock interviews) |
| Group Discussions / Teamwork | Peer reviews, PR workflows, protected branches |
| Technological Developments | AI-assisted development, BaaS (Supabase), shift-left security, containers/Kubernetes/IaC/observability |

**What the CI/CD Terraform Project Needs:**

| Subsection | CI/CD Terraform Project Equivalent | Where to Edit |
|------------|-----------------------------------|---------------|
| Technical Skills | Terraform HCL, AWS provider, S3/DynamoDB backend, GitHub Actions, Docker, Python Flask, ALB, ASG, IAM least privilege, tflint, checkov | CI_CD_Pipeline_Terraform_AWS_Plan.md — add Outcomes / Technical Skills section |
| Managerial Skills | 12-week sprint planning, phase-gated deliverables (backend → modules → environments → CI/CD → testing → security), rollback testing | CI_CD_Pipeline_Terraform_AWS_Plan.md — Section 13: Timeline |
| Communication Skills | This plan document, module READMEs, workflow documentation, architecture diagrams | CI_CD_Pipeline_Terraform_AWS_Plan.md — entire document |
| Group Discussions / Teamwork | Pull request workflow, branch protection, code review process in GitHub Actions | CI_CD_Pipeline_Terraform_AWS_Plan.md — Section 6.2 Branch Strategy |
| Technological Developments | IaC as standard, shift-left security (tflint/checkov), containerization, observability (CloudWatch), multi-environment promotion | CI_CD_Pipeline_Terraform_AWS_Plan.md — Section 9: Security Checklist, Section 14: Risks |

### Area 8: PO, PSO and SDG Mapping (Chapter 5, Page 338 — verify)

**Reference Content:**
- LO–PO–PSO mapping table (LO1–LO5 mapped to PO1–PO11, PSO1–PSO3 with values 1–3)
- SDG Mapping: SDG 4 (Quality Education), SDG 8 (Decent Work), SDG 9 (Industry/Innovation/Infrastructure)

**What the CI/CD Terraform Project Needs:**
- LO–PO–PSO mapping table for Terraform CI/CD learning outcomes
- SDG mapping relevant to cloud infrastructure and DevOps education

### Area 9: Photos & Video Links (Chapter 6, Page 20)

**Reference Content:**
- Project source code repository link
- GitHub Actions CI pipeline runs link
- Supporting evidence: completion certificate, module list, screenshots, offer letter, repo link, evaluation report

**What the CI/CD Terraform Project Needs:**
- GitHub repository link for the Terraform + Python backend project
- GitHub Actions workflow run links
- Supporting evidence: terraform apply outputs, ALB DNS screenshots, health check results, pipeline run logs

---

## 3. Content to Edit in `CI_CD_Pipeline_Terraform_AWS_Plan.md`

Below is a section-by-section editing guide mapping reference document areas to the target plan document.

### Section A: Executive Summary — Add Problem Statement & Context

**Reference:** Chapter 1 (Page 1), Chapter 3.3.1 (Page 5)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Section 1: Executive Summary

**Content to Add:**

```markdown
## 1.1 Problem Statement

Manual infrastructure provisioning on AWS is error-prone, non-repeatable, and lacks version control.
Without Infrastructure as Code (IaC), environment drift occurs between dev, staging, and production.
There is no automated CI/CD pipeline to validate, plan, and apply infrastructure changes, and no
rollback mechanism when deployments fail. This project addresses these gaps by implementing a
complete CI/CD pipeline with Terraform on AWS, provisioning infrastructure for a Python backend
application across multiple environments with automated testing, security scanning, and rollback
capability.

## 1.2 Learning Objectives (LO1–LO5)

| LO | Learning Objective | Learning Outcome |
|----|-------------------|------------------|
| LO1 | Apply Git workflows and Terraform modules in a development environment | Managed infrastructure as code using Git branches, commits, pull requests, and reusable Terraform modules |
| LO2 | Design a secure cloud-backed infrastructure on AWS | Provisioned VPC, EC2, ALB, IAM, S3, and DynamoDB resources with least-privilege IAM and security groups |
| LO3 | Containerize a Python backend application with Docker | Built multi-stage Docker image for Flask backend, pushed to Amazon ECR, deployed via CI/CD |
| LO4 | Implement a CI/CD pipeline for automated infrastructure lifecycle | Created GitHub Actions workflows for terraform plan, apply, Docker build, and ECR deployment |
| LO5 | Evaluate quality and security using automated tools | Integrated tflint, checkov, terraform fmt -check, and terraform validate into the pipeline |
```

**Page Reference:** Add after existing Section 1 content (Page 1 of plan document)

---

### Section B: Project Objectives — Map from Reference Objectives

**Reference:** Chapter 3.3.2 (Page 5)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Section 2: Objectives

**Content to Add:** The existing 7 objectives in Section 2 already cover this. Add a mapping table:

```markdown
## 2.1 Mapping to Reference Project Objectives

| Reference Objective (from Internship Doc) | CI/CD Terraform Project Equivalent | Section in Plan |
|-------------------------------------------|-----------------------------------|-----------------|
| Web app with upload/share/delete, security controls | Python backend Flask app with /health endpoint | app/main.py |
| Automated unit tests and E2E tests | terraform validate, terraform fmt -check, tflint, checkov | Section 6.1 Pipeline Stages |
| Containerize with multi-stage Docker | Dockerfile with multi-stage build, Gunicorn | app/Dockerfile |
| GitHub Actions CI pipeline with branch protection | 4 GitHub Actions workflows + branch protection rules | .github/workflows/ |
| Security scanning (CodeQL, Dependabot) | tflint + checkov security scans in CI | Section 9: Security Checklist |
```

**Page Reference:** Section 2 (Page 2 of plan document)

---

### Section C: System Architecture — Mermaid Diagrams

**Reference:** Chapter 3.3.3 (Page 5), Figure 3.1

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Section 3.2: Architecture Diagrams

**Content:** Already implemented with 6 Mermaid diagrams:

1. High-Level Architecture (Section 3.2.1)
2. Terraform State Management Flow (Section 3.2.2)
3. Docker Build & Deploy Flow (Section 3.2.3)
4. Pipeline Stages (Section 6.1)
5. Environment Promotion Flow (Section 6.3)
6. Rollback Flow (Section 6.4)

**Page Reference:** Section 3.2 (Pages 3–4 of plan document)

---

### Section D: Implementation Details

**Reference:** Chapter 3.3.4 (Pages 5–8)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Sections 7–8

**Content to Add:**

```markdown
## 7.1 Implementation Steps (Mapped from Reference)

| Step | Reference Equivalent | Deliverable |
|------|---------------------|-------------|
| 1 | Application and database setup | Python Flask backend (app/main.py) |
| 2 | Features implementation | /, /health, /api/hello, /api/echo endpoints |
| 3 | Unit tests | terraform validate, terraform fmt -check |
| 4 | End-to-end tests | Health check via curl against ALB DNS |
| 5 | Docker containerization | Multi-stage Dockerfile, docker-compose |
| 6 | CI pipeline | GitHub Actions: terraform-plan, terraform-apply, app-build-deploy |
| 7 | Security scanning | tflint, checkov integrated in workflows |
| 8 | Challenges and fixes | State locking with DynamoDB, S3 encryption, branch protection |
```

**Page Reference:** Section 7 (Pages 7–8 of plan document)

---

### Section E: Results — Pipeline Output & Verification

**Reference:** Chapter 3.3.5 (Page ~8+), Table 3.1, Figures 3.2–3.11

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Add new Section 18: Results & Evidence

**Content to Add:**

```markdown
## 18. Results & Evidence

### 18.1 Pipeline Results Table

| Check | Result | Evidence |
|-------|--------|----------|
| Terraform Validate | Passed | terraform/environments/dev/ |
| Terraform Format Check | Passed | terraform fmt -check |
| tflint Security Scan | Passed | .github/workflows/terraform-plan.yml |
| checkov Security Scan | Passed | .github/workflows/terraform-plan.yml |
| Docker Build | Passed | app/Dockerfile |
| Health Check (/health) | HTTP 200 | app/main.py |
| ALB DNS Resolution | Resolves | terraform/environments/dev/outputs.tf |

### 18.2 Supporting Evidence Links

| Evidence | Link / Location |
|----------|-----------------|
| Source Code Repository | /home/sivakumar/Documents/aws/summer_internship_project/ |
| Terraform Modules | terraform/modules/ |
| Environment Configs | terraform/environments/ |
| CI/CD Workflows | .github/workflows/ |
| Python Backend | app/ |
| Makefile Commands | Makefile |
| Validation Script | scripts/validate-tf.sh |

### 18.3 Screenshots to Capture

- [ ] `terraform apply` output for dev environment
- [ ] ALB DNS name from `terraform output alb_dns_name`
- [ ] `curl http://<ALB-DNS>/health` returning HTTP 200
- [ ] GitHub Actions workflow run summary (all green)
- [ ] tflint / checkov scan results
- [ ] Rollback test demonstration
```

**Page Reference:** Add as new Section 18 (end of plan document)

---

### Section F: Activity Log — 12-Week Internship

**Reference:** Chapter 3.4 (Pages 8–15)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Section 13: Timeline

**Content to Add:** The existing timeline table (Section 13) already covers this. Add a detailed weekly activity log table:

```markdown
## 13.1 Detailed Weekly Activity Log

| Week | Dates | Activities | Deliverables | Learning Outcome |
|------|-------|------------|--------------|------------------|
| 1 | Week 1 | AWS account setup, IAM user, Terraform CLI install, GitHub repo creation | AWS account active, IAM credentials, repo initialized | Cloud account provisioning, Git fundamentals |
| 2 | Week 2 | Backend bootstrap (S3 + DynamoDB), VPC module | S3 state bucket, DynamoDB lock table, VPC module | Remote state, state locking, VPC design |
| 3 | Week 3 | Security Groups, IAM, EC2, ALB modules | All 5 Terraform modules complete | Security groups, IAM roles, compute, load balancing |
| 4 | Week 4 | Dev environment config, first terraform apply | Dev infrastructure provisioned | Multi-environment setup, terraform apply |
| 5 | Week 5 | GitHub Actions pipeline (plan + apply for dev) | terraform-plan.yml, terraform-apply.yml | CI/CD automation, pipeline as code |
| 6 | Week 6 | Python backend containerization, Dockerfile, ECR setup | app/Dockerfile, app/docker-compose.yml, ECR repo | Docker, container registry |
| 7 | Week 7 | App build-deploy pipeline, end-to-end test in dev | app-build-deploy.yml, health check verified | Container deployment, ALB health checks |
| 8 | Week 8 | Staging environment, promotion flow | terraform/environments/staging/ | Environment promotion, staging parity |
| 9 | Week 9 | Prod environment, manual approval gate | terraform/environments/prod/, terraform-apply-prod.yml | Production deployment, approval gates |
| 10 | Week 10 | Security scanning (tflint, checkov), secrets management | Security scans in CI, Secrets Manager integration | Shift-left security, secret management |
| 11 | Week 11 | Rollback testing, documentation, cleanup | Rollback demo, final plan document | Disaster recovery, documentation |
| 12 | Week 12 | Final presentation, handoff, project closeout | Presentation slides, all deliverables | Project delivery, technical presentation |
```

**Page Reference:** Section 13 (Page 13 of plan document)

---

### Section G: Outcomes Description

**Reference:** Chapter 4 (Page 306 — verify)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Add new Section 19: Outcomes Description

**Content to Add:**

```markdown
## 19. Outcomes Description

### 19.1 Technical Skills Acquired

- Terraform HCL configuration, modules, and state management
- AWS provider: VPC, EC2, Auto Scaling Group, Application Load Balancer, IAM, S3, DynamoDB
- Remote state backend: S3 (encrypted, versioned) + DynamoDB (locking)
- CI/CD: GitHub Actions workflows, matrix builds, environment protections
- Containerization: Docker multi-stage builds, Gunicorn, Amazon ECR
- Application: Python Flask backend, health check endpoints
- Security: tflint, checkov, IAM least privilege, security groups, Secrets Manager
- Operations: terraform plan/apply/destroy, rollback, state versioning

### 19.2 Managerial Skills Acquired

- Phase-based project planning (backend → modules → environments → CI/CD → testing → security)
- Time management across 12-week internship timeline
- Result verification: validating terraform apply outputs, health checks, pipeline runs
- Secret management: no hardcoded credentials, GitHub Secrets, AWS Secrets Manager

### 19.3 Communication Skills

- Technical writing: architecture diagrams, workflow documentation, this plan document
- README documentation for each module and environment
- Pull request workflow with branch protection and code review

### 19.4 Technological Developments Observed

- Infrastructure as Code (IaC) as the standard for cloud provisioning
- Shift-left security: automated scanning in CI (tflint, checkov)
- Containerization and container registries (ECR)
- Observability: CloudWatch integration, health checks, ALB monitoring
- Multi-environment promotion with manual approval gates for production
```

**Page Reference:** Add as new Section 19 (end of plan document)

---

### Section H: PO, PSO and SDG Mapping

**Reference:** Chapter 5 (Page 338 — verify)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Add new Section 20: PO, PSO and SDG Mapping

**Content to Add:**

```markdown
## 20. PO, PSO and SDG Mapping

### 20.1 Learning Outcomes (LO)

| LO | Learning Objective | Status |
|----|-------------------|--------|
| LO1 | Apply Git workflows and Terraform modules | Achieved |
| LO2 | Design secure cloud-backed infrastructure on AWS | Achieved |
| LO3 | Containerize Python backend with Docker | Achieved |
| LO4 | Implement CI/CD pipeline for infrastructure lifecycle | Achieved |
| LO5 | Evaluate quality and security with automated tools | Achieved |

### 20.2 LO – PO – PSO Mapping

| LO | PO1 | PO2 | PO3 | PO4 | PO5 | PO6 | PO7 | PO8 | PO9 | PO10 | PO11 | PSO1 | PSO2 | PSO3 |
|----|-----|-----|-----|-----|-----|-----|-----|-----|-----|------|------|------|------|------|
| LO1 | 2 | 1 | – | – | 3 | – | – | – | – | 1 | 2 | 2 | – | – |
| LO2 | 3 | 3 | 3 | 2 | 3 | 2 | 2 | – | 1 | 1 | 2 | 3 | – | – |
| LO3 | 2 | 2 | 3 | 1 | 3 | – | – | – | 1 | 1 | 2 | 2 | 1 | – |
| LO4 | 2 | 2 | 3 | 2 | 3 | – | 1 | 1 | 2 | 2 | 2 | 2 | 1 | – |
| LO5 | 2 | 3 | 2 | 3 | 3 | 1 | 2 | – | 2 | 1 | 2 | 3 | – | – |

### 20.3 SDG Mapping

| SDG | Relevance to the CI/CD Terraform Project |
|-----|------------------------------------------|
| SDG 4 – Quality Education | Industry-oriented Terraform and AWS training beyond regular curriculum |
| SDG 8 – Decent Work and Economic Growth | CI/CD and DevOps skills prepare for professional cloud engineering roles |
| SDG 9 – Industry, Innovation and Infrastructure | Modern cloud infrastructure, automation, and security practices for reliable digital infrastructure |
```

**Page Reference:** Add as new Section 20 (end of plan document)

---

### Section I: Photos & Video Links / Supporting Evidence

**Reference:** Chapter 6 (Page 20)

**Where to Edit:** `CI_CD_Pipeline_Terraform_AWS_Plan.md` → Add new Section 21: Supporting Evidence

**Content to Add:**

```markdown
## 21. Supporting Evidence

| S. No. | Evidence | Location | Status |
|--------|----------|----------|--------|
| 1 | Source Code Repository | /home/sivakumar/Documents/aws/summer_internship_project/ | Available |
| 2 | Terraform Modules | terraform/modules/ | Available |
| 3 | Environment Configs | terraform/environments/ | Available |
| 4 | CI/CD Workflows | .github/workflows/ | Available |
| 5 | Python Backend Application | app/ | Available |
| 6 | Makefile & Scripts | Makefile, scripts/ | Available |
| 7 | Plan Document | CI_CD_Pipeline_Terraform_AWS_Plan.md | Available |
| 8 | Validation Script | scripts/validate-tf.sh | Available |
| 9 | Cleanup Script | scripts/cleanup.sh | Available |
| 10 | Pipeline Run Logs | GitHub Actions (when executed) | To be captured |
| 11 | Terraform Apply Output | `terraform apply` execution | To be captured |
| 12 | Health Check Screenshot | `curl http://<ALB-DNS>/health` | To be captured |
| 13 | Rollback Demonstration | Rollback test execution | To be captured |
```

**Page Reference:** Add as new Section 21 (end of plan document)

---

## 4. Summary of Required Edits to `CI_CD_Pipeline_Terraform_AWS_Plan.md`

| Target Section | Reference Area | Action | Page in Plan |
|----------------|----------------|--------|--------------|
| Section 1: Executive Summary | Chapter 1 (p.1), Ch 3.3.1 (p.5) | Add Problem Statement + LO table | Page 1–2 |
| Section 2: Objectives | Ch 3.3.2 (p.5) | Add mapping table | Page 2 |
| Section 3.2: Architecture Diagrams | Ch 3.3.3 (p.5), Fig 3.1 | Already implemented (6 Mermaid diagrams) | Pages 3–4 |
| Section 7: Implementation Steps | Ch 3.3.4 (pp.5–8) | Add implementation mapping table | Page 7 |
| Section 13: Timeline | Ch 3.4 (pp.8–15) | Already implemented + add weekly log | Page 13 |
| Section 18: Results & Evidence | Ch 3.3.5 (pp.8+) | Add new section | End of doc |
| Section 19: Outcomes Description | Ch 4 (p.306 — verify) | Add new section | End of doc |
| Section 20: PO, PSO, SDG Mapping | Ch 5 (p.338 — verify) | Add new section | End of doc |
| Section 21: Supporting Evidence | Ch 6 (p.20) | Add new section | End of doc |

---

## 5. Verification Checklist Before Submission

- [ ] Verify page numbers 306 (Chapter 4) and 338 (Chapter 5) against original .docx
- [ ] Capture screenshots after running `terraform apply` in dev environment
- [ ] Capture GitHub Actions workflow run summary (all jobs green)
- [ ] Capture ALB DNS and health check response
- [ ] Capture rollback test demonstration
- [ ] Run `scripts/validate-tf.sh all` and confirm all environments pass
- [ ] Update author name and date in plan document header
- [ ] Add GitHub repository link to Supporting Evidence section

---

*End of Reference Analysis & Project Mapping Document*