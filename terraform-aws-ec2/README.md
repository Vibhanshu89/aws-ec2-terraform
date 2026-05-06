# Terraform AWS EC2 Instance - Basic Assignment

A beginner-friendly Terraform project that provisions an Amazon EC2 instance on AWS using Infrastructure as Code (IaC).

---

## 📋 Project Overview

This project demonstrates the fundamental Terraform workflow by:
- Configuring the AWS provider for the `ap-south-1` (Mumbai) region
- Creating an EC2 instance using the **Amazon Linux 2** AMI
- Using instance type **t2.micro** (Free Tier eligible)
- Tagging the instance with `Name = Terraform-Student-Instance`
- Outputting the public IP, instance ID, state, and DNS after deployment

---

## 🗂️ Project Structure

```
terraform-aws-ec2/
├── main.tf          # Provider and EC2 resource configuration
├── variables.tf     # Input variable definitions
├── outputs.tf       # Output values after apply
├── versions.tf      # Terraform and provider version constraints
├── .gitignore       # Git ignore rules for Terraform files
└── README.md        # Project documentation (this file)
```

---

## ✅ Prerequisites

Before you begin, ensure you have the following installed and configured:

1. **Terraform** (v1.0.0 or higher)
   - Download: https://developer.hashicorp.com/terraform/downloads
   - Verify: `terraform -version`

2. **AWS CLI** (v2 recommended)
   - Download: https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html
   - Verify: `aws --version`

3. **AWS Account & Credentials**
   - An active AWS account
   - IAM user with `AmazonEC2FullAccess` permission (or equivalent)
   - AWS credentials configured locally

---

## 🔐 AWS Credentials Setup

Configure your AWS credentials using one of these methods:

### Method 1 — AWS CLI (Recommended)
```bash
aws configure
```
Enter when prompted:
```
AWS Access Key ID [None]: YOUR_ACCESS_KEY_ID
AWS Secret Access Key [None]: YOUR_SECRET_ACCESS_KEY
Default region name [None]: ap-south-1
Default output format [None]: json
```

### Method 2 — Environment Variables
```bash
export AWS_ACCESS_KEY_ID="your-access-key-id"
export AWS_SECRET_ACCESS_KEY="your-secret-access-key"
export AWS_DEFAULT_REGION="ap-south-1"
```

---

## 🚀 Getting Started

### Step 1 — Clone the Repository
```bash
git clone https://github.com/YOUR_USERNAME/terraform-aws-ec2.git
cd terraform-aws-ec2
```

### Step 2 — Initialize Terraform
Downloads the required AWS provider plugin and sets up the backend.

```bash
terraform init
```

**Expected Output:**
```
Initializing the backend...
Initializing provider plugins...
- Finding hashicorp/aws versions matching "~> 5.0"...
- Installing hashicorp/aws v5.x.x...

Terraform has been successfully initialized!
```

### Step 3 — Review the Execution Plan
Shows what resources Terraform will create, modify, or destroy — without making any actual changes.

```bash
terraform plan
```

**Expected Output (summary):**
```
Terraform will perform the following actions:

  # aws_instance.my_instance will be created
  + resource "aws_instance" "my_instance" {
      + ami           = "ami-0f58b397bc5c1f2e8"
      + instance_type = "t2.micro"
      + tags          = {
          + "Environment" = "Learning"
          + "ManagedBy"   = "Terraform"
          + "Name"        = "Terraform-Student-Instance"
        }
      ...
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

### Step 4 — Apply the Configuration
Creates the actual AWS resources. Terraform will ask for confirmation.

```bash
terraform apply
```

Type `yes` when prompted:
```
Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes
```

**Expected Output:**
```
aws_instance.my_instance: Creating...
aws_instance.my_instance: Still creating... [10s elapsed]
aws_instance.my_instance: Still creating... [20s elapsed]
aws_instance.my_instance: Creation complete after 32s [id=i-0xxxxxxxxxxxxxxxxx]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

instance_id         = "i-0xxxxxxxxxxxxxxxxx"
instance_public_dns = "ec2-xx-xx-xx-xx.ap-south-1.compute.amazonaws.com"
instance_public_ip  = "xx.xx.xx.xx"
instance_state      = "running"
```

---

## 🔧 Useful Commands

| Command | Description |
|---|---|
| `terraform init` | Initialize working directory and download providers |
| `terraform validate` | Check configuration syntax for errors |
| `terraform fmt` | Format `.tf` files to canonical style |
| `terraform plan` | Preview changes before applying |
| `terraform apply` | Create/update real infrastructure |
| `terraform show` | Display current state |
| `terraform output` | Print output values |
| `terraform destroy` | Remove all managed resources |

---

## 🛑 Destroying Resources

> ⚠️ **Important:** Always destroy resources when done to avoid unexpected AWS charges.

```bash
terraform destroy
```

Type `yes` when prompted to confirm deletion.

---

## 📄 Resource Details

| Property | Value |
|---|---|
| **Provider** | AWS (hashicorp/aws ~> 5.0) |
| **Region** | ap-south-1 (Mumbai) |
| **AMI** | ami-0f58b397bc5c1f2e8 (Amazon Linux 2) |
| **Instance Type** | t2.micro (Free Tier eligible) |
| **Instance Name** | Terraform-Student-Instance |

---

## 📁 File Descriptions

- **`main.tf`** — Core configuration: AWS provider setup and EC2 instance resource definition.
- **`variables.tf`** — Declares input variables (region, AMI ID, instance type, name) with default values.
- **`outputs.tf`** — Defines output values (public IP, instance ID, state, DNS) printed after `apply`.
- **`versions.tf`** — Pins Terraform CLI version (`>= 1.0.0`) and AWS provider version (`~> 5.0`).
- **`.gitignore`** — Excludes sensitive files (`.tfstate`, `.terraform/`, `.tfvars`) from version control.

---

## ⚠️ Important Notes

- **Never commit** `.tfstate` files or `.terraform/` directories to Git — they may contain sensitive data.
- The `t2.micro` instance type is **Free Tier eligible** for the first 750 hours/month.
- The AMI `ami-0f58b397bc5c1f2e8` is specific to the **ap-south-1** region. Use a different AMI ID if changing regions.

---

## 👨‍💻 Author

**Student Assignment** — Terraform Basics with AWS EC2  
Infrastructure as Code (IaC) learning project
