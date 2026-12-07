# Simple Python Backend — CI/CD Pipeline with Terraform on AWS

A minimal Flask-based Python backend application designed to be containerized and deployed
to AWS as part of the **CI/CD Pipeline with Terraform** project.

This backend is the application workload that the Terraform-provisioned infrastructure
(VPC, compute, load balancer, etc.) will host and serve traffic to.

---

## Project Context

This app is one component of the larger CI/CD pipeline described in
`CI_CD_Pipeline_Terraform_AWS_Plan.md`:

```
Developer → Git Repo → CI/CD (GitHub Actions) → Terraform → AWS Infrastructure
                                              → Docker Build → ECR → Deploy App
```

The pipeline will:
1. Build this Python app into a Docker image
2. Push the image to Amazon ECR
3. Provision AWS infrastructure with Terraform
4. Deploy the container to the provisioned infrastructure
5. Route traffic via an Application Load Balancer to `/health`

---

## Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/` | App info (name, version, environment, status) |
| `GET` | `/health` | Health check (used by ALB target groups / auto-scaling) |
| `GET` | `/api/hello?name=X` | Returns a greeting message |
| `POST` | `/api/echo` | Echoes back the JSON request body |

---

## Run Locally

### Option 1: Docker Compose (Recommended)

```bash
cd app

# Build and start
docker-compose up --build

# Run in background
docker-compose up -d --build

# Stop and remove containers
docker-compose down
```

The app will be available at `http://localhost:5000`.

### Option 2: Plain Docker

```bash
cd app

# Build image
docker build -t ci-cd-backend:latest .

# Run container
docker run -p 5000:5000 \
  -e APP_NAME=ci-cd-demo-backend \
  -e APP_VERSION=1.0.0 \
  -e ENVIRONMENT=dev \
  ci-cd-backend:latest
```

### Option 3: Directly with Python

```bash
cd app

# Create and activate virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Set environment variables
export APP_NAME=ci-cd-demo-backend
export APP_VERSION=1.0.0
export ENVIRONMENT=dev

# Run the app
python main.py
```

---

## Test the Endpoints

```bash
# Root endpoint
curl http://localhost:5000/

# Health check (used by AWS ALB)
curl http://localhost:5000/health

# Hello API
curl "http://localhost:5000/api/hello?name=Intern"

# Echo API
curl -X POST http://localhost:5000/api/echo \
  -H "Content-Type: application/json" \
  -d '{"key":"value"}'
```

---

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `APP_NAME` | `ci-cd-demo-backend` | Application name shown in API responses |
| `APP_VERSION` | `1.0.0` | Application version |
| `ENVIRONMENT` | `dev` | Deployment environment (dev / staging / prod) |
| `PORT` | `5000` | Port the app listens on |
| `FLASK_DEBUG` | `false` | Enable Flask debug mode (set to `true` only in dev) |

---

## CI/CD Deployment Flow

The GitHub Actions pipeline (defined in `.github/workflows/`) handles the full lifecycle:

1. **Build** — `docker build` using `Dockerfile`
2. **Scan** — `tflint` / `checkov` security scans on Terraform + app
3. **Push** — Image pushed to Amazon ECR
4. **Plan** — `terraform plan` previews infrastructure changes
5. **Apply** — `terraform apply` provisions AWS resources
6. **Deploy** — New container image deployed to provisioned infrastructure
7. **Verify** — `/health` endpoint checked by load balancer

---

## Project Structure

```
app/
├── main.py          # Flask application
├── requirements.txt # Python dependencies (Flask, Gunicorn)
├── Dockerfile       # Multi-stage container image definition
├── docker-compose.yml # Local development orchestration
├── README.md        # This file
└── .gitignore       # Python, Docker, IDE, and OS ignore rules
```

---

## Next Steps (from the Project Plan)

- [ ] Add Terraform module to provision EC2 / ECS / EKS for this backend
- [ ] Add GitHub Actions workflow to build and push Docker image to ECR
- [ ] Configure Application Load Balancer with `/health` target group
- [ ] Deploy to dev environment via pipeline
- [ ] Promote to staging and prod with manual approval gates
