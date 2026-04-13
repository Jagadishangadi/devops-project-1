# Project 1: Auto-Scaled Web App on AWS

![CI/CD](https://github.com/YOUR_USERNAME/devops-project-1/actions/workflows/deploy.yml/badge.svg)

## Architecture

```
Internet
    │
    ▼
Application Load Balancer  ← distributes traffic
    │              │
    ▼              ▼
EC2 t2.micro   EC2 t2.micro   ← Auto Scaling Group
                                  min: 1  |  desired: 2  |  max: 4
                                  scale UP   when CPU > 70%
                                  scale DOWN when CPU < 30%

Terraform state → S3 bucket + DynamoDB lock table
```

## What This Project Demonstrates

| Skill | How |
|-------|-----|
| Infrastructure as Code | Terraform provisions everything — VPC, subnets, IGW, ALB, ASG, CloudWatch |
| Auto Scaling | CloudWatch CPU alarms trigger scale-up/down policies |
| Load Balancing | ALB routes traffic across instances; health checks remove unhealthy ones |
| Remote State | Terraform state stored in S3 with DynamoDB locking |
| CI/CD Pipeline | GitHub Actions: fmt + validate + plan on every push; apply on merge to main |
| GitOps | `terraform plan` output posted as PR comment before any change is applied |

## Tech Stack

| Tool | Purpose |
|------|---------|
| Terraform | Infrastructure as Code |
| AWS EC2 (t2.micro) | Compute — free tier |
| AWS ALB | Application Load Balancer |
| AWS ASG | Auto Scaling Group |
| AWS S3 | Terraform remote state |
| AWS DynamoDB | State lock table |
| AWS CloudWatch | CPU-based scaling alarms |
| Python + Flask | Web application |
| GitHub Actions | CI/CD pipeline |

## File Structure

```
devops-project-1/
├── app/
│   ├── app.py                ← Flask web app
│   └── requirements.txt
├── terraform/
│   ├── main.tf               ← all AWS resources
│   ├── variables.tf          ← configurable values
│   ├── outputs.tf            ← prints app URL
│   └── user_data.sh          ← EC2 startup script
├── .github/
│   └── workflows/
│       └── deploy.yml        ← CI/CD pipeline
├── setup_state.sh            ← creates S3 + DynamoDB for state
├── .gitignore
└── README.md
```

## How to Deploy

### Prerequisites
- AWS account with an IAM user (AdministratorAccess policy)
- AWS CLI configured (`aws configure`)
- Terraform installed (`brew install terraform`)
- Git installed

### Step 1 — Create remote state bucket (run once)
```bash
# Edit setup_state.sh — change BUCKET_NAME to something unique
bash setup_state.sh
```

### Step 2 — Update bucket name in main.tf
Open `terraform/main.tf` and replace `REPLACE-WITH-YOUR-BUCKET-NAME`
with the bucket name you just created.

### Step 3 — Deploy
```bash
cd terraform
terraform init
terraform plan
terraform apply
```

### Step 4 — See your app
Copy the `app_url` from the Terraform output and open it in a browser.
Refresh several times — the instance ID changes, proving load balancing works.

## CI/CD Pipeline

Every git push triggers:
1. `terraform fmt -check` — catches formatting errors
2. `terraform validate` — catches syntax errors
3. `terraform plan` — previews changes (posted as PR comment)
4. `terraform apply` — deploys (main branch only, on push)

## Cost

| Resource | Cost |
|----------|------|
| EC2 t2.micro × 2 | Free (750 hrs/month free tier) |
| S3 state bucket | Free (5 GB free tier) |
| DynamoDB lock table | Free (25 GB free tier) |
| ALB | ~$0.02/hr (~$16/mo if always on) |
| **Total** | **~$0 if you destroy when not in use** |

**Always run `terraform destroy` when done for the day.**

## How to Destroy

```bash
cd terraform
terraform destroy
```

Your code stays safe in GitHub. Redeploy anytime with `terraform apply`.

## CV Line

> "Provisioned auto-scaling AWS infrastructure using Terraform (VPC, ALB, ASG,
> CloudWatch CPU alarms). Built GitHub Actions CI/CD pipeline with GitOps workflow:
> plan previewed on every PR, applied automatically on merge to main."
