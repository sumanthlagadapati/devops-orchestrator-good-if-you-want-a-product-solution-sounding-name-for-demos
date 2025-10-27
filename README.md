```markdown
# Multi‑Account Terraform + Ansible + Jenkins Reference

This repository provides a production-ready, modular Terraform layout that provisions networking, compute, and database resources across multiple AWS environments/accounts (dev, test, qa, prod). It also includes examples for:

- Ansible playbook for instance configuration management
- Jenkins pipeline (Jenkinsfile) for CI/CD and change management orchestration
- Scripts to generate Ansible inventory from Terraform outputs
- GitHub branching & PR process guidance (CONTRIBUTING.md)

High-level architecture
- module/network: VPC, public/private subnets, IGW, NAT gateways, route tables, VPC endpoints
- module/compute: ALB, target group, Launch Template, ASG, lifecycle hook, CloudWatch alarms, RDS (Multi-AZ) using Secrets Manager for DB password
- Environments: `environments/{dev,test,qa,prod}` -- each contains a `terraform.tfvars` with per-account values (e.g., assume_role_arn, hosted zone)
- Ansible: `ansible/playbook.yml` configures instances after provisioning
- Jenkins: `jenkins/Jenkinsfile` demonstrates a pipeline that runs Terraform + Ansible (with manual approval for prod)

Security & best practices (summary)
- DB password stored in AWS Secrets Manager (optionally created or reused)
- No hard-coded passwords in code; pass sensitive variables via Terraform Cloud variables, Vault, or CI credentials
- SSM Instance Profile attached to EC2 instances so you can use Session Manager instead of SSH
- NAT gateways per AZ for private subnet outbound, configurable for cost/perf tradeoffs
- ALB in public subnets fronting app servers in private subnets; App SG only allows traffic from ALB SG
- CloudWatch alarms and autoscaling target tracking in place; extend with SNS/PagerDuty for on-call

Quickstart (per environment/account)
1. Copy or edit `environments/<env>/terraform.tfvars` to supply account-specific values (assume_role_arn or aws_profile, hosted_zone_id, record_name).
2. From the repo root:
   ```
   cd environments/dev
   terraform init
   terraform plan -var-file=terraform.tfvars
   terraform apply -var-file=terraform.tfvars
   ```
   For `prod` use `apply` only after review and approve pipeline in Jenkins.
3. Optionally run `scripts/inventory_from_terraform.sh environments/dev` to generate an Ansible inventory JSON/INI and then run Ansible from Jenkins or locally:
   ```
   ansible-playbook -i inventory.ini ansible/playbook.yml --private-key ~/.ssh/yourkey.pem -u ec2-user
   ```
4. Use Jenkins pipeline (see `jenkins/Jenkinsfile`) to automate plan/apply and run Ansible; configure credentials inside Jenkins (AWS credentials, SSH key, GitHub token).

What’s included
- Terraform root and modules (`modules/network`, `modules/compute`)
- Environment variable files under `environments/`
- Ansible playbook and sample inventory generation script
- Jenkinsfile with stages for plan/apply and ansible (with manual approval gate for prod)
- CONTRIBUTING.md describing GitHub branching and PR workflow

Need help customizing
- I can add ACM certificate + HTTPS ALB listener and automated certificate provisioning using `aws_acm_certificate` + DNS validation in Route53.
- I can add SNS/PagerDuty integration for CloudWatch alarms and on-call notifications.
- I can replace Secrets Manager creation with Terraform Cloud remote variables or HashiCorp Vault integration.
- I can add GitHub Actions-based change management examples if you prefer GitHub-native pipelines.

Start by editing `environments/dev/terraform.tfvars` with your account's settings. Happy to walk through first `terraform plan` output together.
```