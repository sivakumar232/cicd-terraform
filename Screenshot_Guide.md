# Screenshot Guide — Figures 3.2 to 3.11 (with/without AWS)

This maps every figure in the internship report replacement guide to **how to capture it**,
and clearly marks which ones **work without AWS** vs. which **need AWS permissions**.

---

## TL;DR

- ✅ **6 of 10 figures can be captured RIGHT NOW without AWS** (offline)
- 🔴 **4 figures need AWS** (IAM permissions must be fixed first) OR GitHub
- Real artifacts already generated in this repo are listed in Section 3

---

## 1. Figure-by-Figure Breakdown

| Fig | Description (from replacement guide) | Needs AWS? | How to capture |
|-----|--------------------------------------|------------|----------------|
| **3.2** | `terraform apply` output showing resources created in dev | 🔴 Yes | Fix IAM → run `tf.sh apply` → screenshot terminal |
| **3.3** | ALB DNS from `terraform output alb_dns_name` | 🔴 Yes | After apply → `tf.sh output alb_dns_name` |
| **3.4** | `curl http://<ALB-DNS>/health` returns HTTP 200 | 🟢 Offline substitute | `curl http://localhost:5001/health` (Docker) — already running |
| **3.5** | S3 state bucket with versioning + encryption | 🔴 Yes (or code) | AWS Console screenshot **or** screenshot `terraform/backend/main.tf` code + checkov pass |
| **3.6** | DynamoDB state lock table | 🔴 Yes | AWS Console → DynamoDB → `terraform-lock-table` |
| **3.7** | `terraform validate` + `fmt -check` passing | 🟢 **Offline** | Run `tf.sh validate` → screenshot "Success! The configuration is valid." |
| **3.8** | Python backend running in Docker at localhost:5000 | 🟢 **Offline** | `docker build` + run → open `http://localhost:5001/` |
| **3.9** | GitHub Actions pipeline run, all jobs passing | 🟡 GitHub | Push repo → Actions tab (AWS steps still need `AWS_ROLE_ARN`) |
| **3.10** | Pull request blocked by a failing Terraform check | 🟡 GitHub | Open PR with a broken `.tf` file → show red check |
| **3.11** | tflint / checkov infrastructure scan results | 🟢 **Offline** | `checkov-report.txt` already generated (77 passed / 36 failed) |

---

## 2. Exact Commands (Copy-Paste)

### Fig 3.4 — Health check (offline substitute)
```bash
# container already running as ci-cd-backend-demo on port 5001
curl http://localhost:5001/health
```
Screenshot the JSON output. For the real ALB version (Fig 3.4 proper), replace with `http://<ALB-DNS>/health` after AWS deploy.

### Fig 3.7 — terraform validate (offline)
```bash
cd terraform/environments/dev
../../scripts/tf.sh validate
# → Success! The configuration is valid.
```
Screenshot the green "Success!" line.

### Fig 3.8 — Docker app (offline)
```bash
docker build -t ci-cd-backend:latest ./app
docker run -d --name ci-cd-backend-demo -p 5001:5000 ci-cd-backend:latest
# open http://localhost:5001/ in a browser
```
Screenshot the browser showing the JSON response + the `docker ps` output.

### Fig 3.11 — security scan (offline)
```bash
docker run --rm -v "$PWD/terraform":/tf bridgecrew/checkov:latest \
  -d /tf --framework terraform --compact | tee checkov-report.txt
```
Screenshot the top (summary) + a few check lines. Summary line:
`Passed checks: 77, Failed checks: 36, Skipped checks: 0`

### Fig 3.2 / 3.3 / 3.5 / 3.6 — require AWS
```bash
# Only after IAM permissions are fixed (attach scripts/iam-policy-ci-cd-terraform.json)
cd terraform/backend && ../../scripts/tf.sh apply -auto-approve
cd ../environments/dev && ../../scripts/tf.sh init && ../../scripts/tf.sh apply -auto-approve
../../scripts/tf.sh output alb_dns_name
```
- Fig 3.2 → terminal during `apply`
- Fig 3.3 → `terraform output alb_dns_name`
- Fig 3.5 → AWS Console → S3 → state bucket → Properties (versioning + encryption)
- Fig 3.6 → AWS Console → DynamoDB → Tables → `terraform-lock-table`

### Fig 3.9 / 3.10 — require GitHub (not AWS)
1. Push the repo to GitHub
2. Add secret `AWS_ROLE_ARN` (Settings → Secrets → Actions)
3. Push to `develop` → Actions tab shows the workflow run (Fig 3.9)
4. Open a PR that breaks a `.tf` file → the check fails and merge is blocked (Fig 3.10)

---

## 3. Artifacts Already Generated (ready in the repo)

| File | What it shows | Use for |
|------|---------------|---------|
| `terraform-graph.png` | Visual Terraform dependency graph (rendered) | Extra figure / architecture evidence |
| `terraform-graph.dot` | Raw graph source | Backup |
| `checkov-report.txt` | Full security scan (77 passed / 36 failed) | **Fig 3.11** |
| terminal output | `terraform validate` = Success (dev/staging/prod) | **Fig 3.7** |
| Docker container `ci-cd-backend-demo` | Running app at `localhost:5001` | **Fig 3.8 / 3.4** |

---

## 4. Screenshot Checklist

Without AWS (do these now):
- [ ] Fig 3.7 — `terraform validate` success (dev, staging, prod)
- [ ] Fig 3.8 — Docker build + browser at `localhost:5001`
- [ ] Fig 3.4 (offline) — `curl localhost:5001/health`
- [ ] Fig 3.11 — checkov report (`checkov-report.txt`)
- [ ] Bonus — `terraform-graph.png`

Need AWS (after attaching IAM policy):
- [ ] Fig 3.2 — `terraform apply` output
- [ ] Fig 3.3 — `terraform output alb_dns_name`
- [ ] Fig 3.4 (real) — `curl <ALB-DNS>/health`
- [ ] Fig 3.5 — S3 state bucket properties
- [ ] Fig 3.6 — DynamoDB lock table

Need GitHub (optional):
- [ ] Fig 3.9 — Actions run
- [ ] Fig 3.10 — blocked PR

---

## 5. Important: the Python app is already live for screenshots

The Docker container `ci-cd-backend-demo` is running on **http://localhost:5001**.

Open these in your browser and screenshot:
- http://localhost:5001/           → app info JSON
- http://localhost:5001/health    → healthy JSON
- http://localhost:5001/api/hello?name=Intern → greeting JSON

---

*End of Screenshot Guide.*
