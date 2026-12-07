# Figure Captions — CI/CD Pipeline with Terraform on AWS

Use these captions/descriptions in the internship report in place of the old
Secure File Sharing figures. Each entry has a **caption** (bold short line) and a
**one-line description** (the text that goes under the figure, matching the report style).

Legend: 🟢 = captured without AWS · 🔴 = needs AWS · 🟡 = needs GitHub

---

## Figures 3.2 – 3.11

### Figure 3.2: Terraform apply output for the dev environment 🔴
**Caption:** Figure 3.2: Terraform apply creating the dev AWS infrastructure.
**Description:** The terminal shows `terraform apply` provisioning 24 resources — VPC, subnets, NAT gateways, security groups, IAM role, launch template, Auto Scaling Group and Application Load Balancer — and ending with "Apply complete!".

### Figure 3.3: ALB DNS name from Terraform output 🔴
**Caption:** Figure 3.3: `terraform output alb_dns_name` returning the load balancer endpoint.
**Description:** After apply, Terraform prints the public DNS name of the Application Load Balancer (e.g., `dev-app-alb-xxxxxxxx.us-east-1.elb.amazonaws.com`), which is used to reach the backend.

### Figure 3.4: Health check returning HTTP 200 🟢/🔴
**Caption:** Figure 3.4: The `/health` endpoint returning a healthy response.
**Description:** `curl` against `/health` returns `{"status":"healthy", ...}` with HTTP 200 — the same check the ALB target group uses to keep instances in service. (Offline: `curl http://localhost:5001/health`; deployed: `curl http://<ALB-DNS>/health`.)

### Figure 3.5: S3 Terraform state bucket 🔴
**Caption:** Figure 3.5: The S3 bucket storing Terraform state with versioning and encryption enabled.
**Description:** The AWS Console shows the state bucket `ci-cd-terraform-state-866017705835` with **versioning enabled** and **default encryption (SSE)** on, proving remote state is durable and secure.

### Figure 3.6: DynamoDB state lock table 🔴
**Caption:** Figure 3.6: The DynamoDB table used for Terraform state locking.
**Description:** The `terraform-lock-table` in DynamoDB shows the `LockID` partition key used to prevent two Terraform runs from modifying the same state at once.

### Figure 3.7: Terraform validate and format check passing 🟢
**Caption:** Figure 3.7: `terraform validate` and `terraform fmt -check` passing for all environments.
**Description:** The terminal shows the green message **"Success! The configuration is valid."** for the dev, staging and production environments, and the format check completes with no differences.

### Figure 3.8: Python backend running in Docker 🟢
**Caption:** Figure 3.8: The Python Flask backend served from the Docker image.
**Description:** The container built from the multi-stage Dockerfile runs on port 5000 and the browser shows the JSON response from the backend at `http://localhost:5001/`.

### Figure 3.9: GitHub Actions pipeline run with all jobs passing 🟡
**Caption:** Figure 3.9: The GitHub Actions CI/CD pipeline run with all jobs passing.
**Description:** A workflow run on the `develop` branch shows the jobs — Terraform plan/apply, Docker build, ECR push and health check — all completed successfully (green checks).

### Figure 3.10: Pull request blocked by a failing Terraform check 🟡
**Caption:** Figure 3.10: A pull request blocked because a Terraform check failed.
**Description:** A deliberately broken `.tf` change makes the validation job fail, the dependent jobs are skipped, and the branch protection rule blocks the merge.

### Figure 3.11: Infrastructure security scan results 🟢
**Caption:** Figure 3.11: The checkov security scan summary for the Terraform code.
**Description:** The scan reports **77 passed and 36 failed checks**, listing findings such as missing S3 access logging and cross-region replication, demonstrating shift-left security in the pipeline.

---

## Bonus Figure (extra evidence)

### Figure 3.12 (optional): Terraform dependency graph 🟢
**Caption:** Figure 3.12: The Terraform resource dependency graph for the dev environment.
**Description:** Generated with `terraform graph` and rendered with Graphviz, the diagram shows how the AWS resources depend on one another (VPC → subnets → security groups → EC2/ALB).

---

## What the actual generated files/pictures are

| File / Picture | What it shows | Suggested caption |
|----------------|---------------|-------------------|
| `terraform-graph.png` | A box-and-arrow diagram of every Terraform resource and how they connect (VPC, subnets, NAT, SGs, IAM, launch template, ASG, ALB, etc.) | **Figure 3.12: Terraform dependency graph** |
| `checkov-report.txt` | Plain-text security scan listing each passed/failed check and the summary line "Passed checks: 77, Failed checks: 36" | **Figure 3.11: checkov security scan results** |
| Browser at `localhost:5001/` | JSON showing app name, version, environment, status | **Figure 3.8: Python backend running in Docker** |
| Browser at `localhost:5001/health` | JSON `{"status":"healthy",...}` | **Figure 3.4: Health endpoint returning healthy** |
| Terminal `terraform validate` | Green "Success! The configuration is valid." | **Figure 3.7: terraform validate passing** |
| Terminal `docker build` | Build steps ending "Successfully tagged ci-cd-backend:latest" | Supporting evidence for Figure 3.8 |

---

## Quick mapping: which pictures are ready vs pending

| Figure | Status | Where it comes from |
|--------|--------|---------------------|
| 3.2 | 🔴 pending AWS | `terraform apply` terminal |
| 3.3 | 🔴 pending AWS | `terraform output alb_dns_name` |
| 3.4 | 🟢 ready (offline) | `curl localhost:5001/health` |
| 3.5 | 🔴 pending AWS | AWS Console → S3 |
| 3.6 | 🔴 pending AWS | AWS Console → DynamoDB |
| 3.7 | 🟢 ready | `terraform validate` (done for 3 envs) |
| 3.8 | 🟢 ready | Docker container on `localhost:5001` |
| 3.9 | 🟡 pending GitHub | Actions tab |
| 3.10 | 🟡 pending GitHub | Pull request page |
| 3.11 | 🟢 ready | `checkov-report.txt` |
| 3.12 (bonus) | 🟢 ready | `terraform-graph.png` |

---

*End of Figure Captions.*
