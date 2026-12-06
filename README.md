# AWS Terraform Infrastructure

A small, real AWS setup built with Terraform: a VPC with public
and private subnets, one EC2 web server, and a private, versioned,
encrypted S3 bucket.

```
                    Internet
                       |
                Internet Gateway
                       |
   +------------------- VPC 10.0.0.0/16 -------------------+
   |                                                         |
   |  Public subnet 10.0.1.0/24     Private subnet 10.0.2.0/24 |
   |  EC2 web server (t2.micro)     (for a database later)    |
   |  HTTP 80 open, SSH from my_ip                           |
   +---------------------------------------------------------+
   S3 bucket (versioned, encrypted, public access blocked)
```

## What it creates

| Resource | File | Notes |
| --- | --- | --- |
| VPC `10.0.0.0/16`, DNS hostnames on | `vpc.tf` | Public + private subnet |
| Internet gateway + public route table | `vpc.tf` | Private subnet has no internet route |
| EC2 `t2.micro`, Amazon Linux 2023 | `ec2.tf` | Installs httpd on boot, serves a hello page |
| Security group | `ec2.tf` | HTTP 80 open, SSH 22 only from `my_ip` |
| S3 bucket | `s3.tf` | Versioning + AES256 encryption, public access blocked |

## Cost

A `t2.micro` in `us-east-1` is Free Tier eligible for a new AWS
account. There is **no NAT gateway** on purpose — it costs about
$30/month. The private subnet simply has no internet access yet.
Always run `terraform destroy` when you are done testing, or the
instance keeps billing.

## Prerequisites

- An AWS account, and AWS credentials on your machine
  (`aws configure`, or `AWS_ACCESS_KEY_ID` /
  `AWS_SECRET_ACCESS_KEY` in your environment). **Never commit
  credentials** — this repo contains none.
- Terraform >= 1.5. Install from
  [terraform.io/downloads](https://developer.hashicorp.com/terraform/install).

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars: set my_ip to your own IP, and key_name
# to an EC2 key pair you already have (or leave it empty).

terraform init
terraform plan
terraform apply        # type yes — creates real resources
terraform output website_url
# open the URL: "Hello from devops-portfolio, deployed with Terraform!"

terraform destroy      # when done — type yes
```

## CI

`.github/workflows/terraform.yml` runs on every push and pull
request: `terraform fmt -check`, `terraform init -backend=false`,
`terraform validate`. It never applies — applying creates real,
billable resources, so that stays manual.

## What was verified here, and what was not

- `terraform fmt -check`, `terraform init -backend=false` and
  `terraform validate` were run here and pass (see the CI run on
  the first push).
- `terraform plan` / `terraform apply` were **not** run here —
  they need your AWS account and credentials, and they create
  billable resources. Run them on your own machine and report the
  exact error if one appears.
