# Terraform Jenkins — Interview‑Ready Repo (2025)

A clean, reproducible **Terraform** project that stands up **Jenkins on AWS EC2**, with:
- **S3 remote state** (+ native S3 locking), versioning, and encryption
- VPC, public subnets, IGW, routes
- Security groups for **SSH (22)** and **Jenkins (8080)**
- Jenkins auto‑install via **cloud‑init/user_data**
- Optional **Jenkinsfile** pipeline (fmt/validate/init/plan → manual approve → apply)

> Designed to be easy to demo on a personal account and straightforward to upgrade to production patterns (ALB+HTTPS, private subnets, SSM).

---

## Quick Start

### 0) Prereqs
- Terraform **v1.10+** (v1.11+ recommended)
- AWS account with IAM user/role for EC2/VPC/S3
- AWS CLI configured (`aws sts get-caller-identity` works)

### 1) Bootstrap remote state (one‑time per account/region)
```bash
cd backend-bootstrap
terraform init
terraform apply -auto-approve   -var='bucket_name=YOUR_UNIQUE_TF_STATE_BUCKET'   -var='aws_region=ap-south-1'
cd ..
```

### 2) Configure backend
```bash
cp backend.hcl.example backend.hcl
# edit: bucket, key, region (keep use_lockfile = true)
```

### 3) Initialize Terraform with backend
```bash
terraform init -backend-config=backend.hcl
```

### 4) Variables
```bash
cp terraform.tfvars.example terraform.tfvars
# set allowed_ssh_cidr / allowed_jenkins_cidr to YOUR_IP/32
```

### 5) Plan & Apply
```bash
terraform fmt -check && terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

### 6) Outputs
- `jenkins_public_ip`
- `jenkins_url` → open `http://IP:8080`

### 7) Destroy when done
```bash
terraform destroy
```

---

## Files
```
.
├─ backend.hcl.example         # backend values passed during init
├─ versions.tf                 # Terraform / provider versions
├─ provider.tf                 # AWS provider (region via variable)
├─ backend.tf                  # s3 backend stub (values supplied externally)
├─ variables.tf                # inputs (CIDRs, instance type, ports...)
├─ main.tf                     # VPC, subnets, IGW, routes, SGs, EC2 + user_data
├─ outputs.tf                  # Jenkins IP + URL
├─ terraform.tfvars.example    # sample config (edit & copy to terraform.tfvars)
├─ Jenkinsfile                 # optional CI pipeline
├─ .gitignore                  # keeps secrets/state/plan files out of git
├─ LICENSE                     # MIT
├─ docs/INTERVIEW_GUIDE.md     # talking points & Q&A
└─ backend-bootstrap/          # creates S3 bucket with versioning + SSE
   ├─ main.tf
   ├─ variables.tf
   └─ outputs.tf
```

---

## Hardening (next steps)
- Put Jenkins in **private** subnets; front with **ALB + HTTPS (ACM)**.
- Replace SSH with **SSM Session Manager**; close port 22 to internet.
- Restrict SGs to office/VPN CIDRs; add `tflint`/`tfsec` to pipeline.
- Use **Jenkins Configuration as Code (JCasC)** to make Jenkins reproducible.
