# COP4493 – Project-1: Static Website on AWS

| | |
|---|---|
| **AWS Account ID** | `471112596722` |
| **S3 Website URL** | http://meteproje.s3-website-us-east-1.amazonaws.com |
| **EC2 / ALB URL** | http://meteproje-alb-1069300141.us-east-1.elb.amazonaws.com |
| **Region** | us-east-1 |
| **Repository** | https://github.com/metetuncer/cop4493-project |

## Architecture

**Step 1 – S3:** `site/` content is served with S3 Static Website Hosting (public-read bucket policy).

**Step 2 – EC2:**
- VPC `10.0.0.0/16` across 2 Availability Zones
  - 2 public subnets → Internet Gateway
  - 2 private subnets → each routes `0.0.0.0/0` to the NAT Gateway in its own AZ (2 NAT Gateways for high availability)
- EC2 (Amazon Linux 2023 + nginx) in a private subnet, no public IP
- Internet-facing Application Load Balancer in the public subnets forwards HTTP:80 to the EC2 target group
- Security groups: ALB accepts 80 from anywhere; EC2 accepts 80 only from the ALB security group

## CI/CD (GitHub Actions)

`.github/workflows/deploy.yml` runs on every push to `main` and syncs `site/` to the S3 bucket with `aws s3 sync --delete`.

Required repository secrets: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN`, `S3_BUCKET`.

> **Note:** AWS Academy Learner Lab credentials are temporary and change each lab session. To re-run the workflow, start the lab, copy the new values from *AWS Details*, and update the three AWS secrets.
