# Interview Guide — Terraform Jenkins

**Pitch**: IaC with Terraform provisioning Jenkins on AWS; S3 remote state (versioning + encryption) with native S3 locking; Jenkins installed via user_data; pipeline runs fmt/validate/plan with manual gate before apply; IAM roles/credentials injected—no secrets in code.

## Key Talking Points
- Remote state (S3) + locking; why and how.
- VPC design, RFC1918 CIDRs, SGs for 22 & 8080 (tightened).
- Jenkins install via user_data; initial admin password path.
- Pipeline: fmt/validate/init/plan → approve → apply; lint/security optional.
- Cost & safety: micro instance, gp3 ≤ 30GB, no NAT GW/ALB by default, budgets.
- Hardening: ALB+HTTPS (ACM), private subnets, SSM over SSH, JCasC.

## Commands
```
terraform fmt -check
terraform validate
terraform init -backend-config=backend.hcl
terraform plan -out=tfplan
terraform apply tfplan
terraform destroy
```

## Debugging
- State lock: verify and release only if no active run.
- S3/Dynamo* (if used): ensure IAM perms for List/Get/Put/Delete.
- Jenkins reachability: SG rules, public IP, user_data logs (/var/log/cloud-init.log).
- AMI/arch mismatch: choose x86_64 (t3.*) or arm64 (t4g.*) accordingly.
