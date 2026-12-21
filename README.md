# AWS VPC Terraform Module

This repository contains reusable Terraform modules for provisioning AWS infrastructure, starting with a custom Virtual Private Cloud (VPC) module configured with an S3 remote backend and S3-native state locking.

## Project Structure

```text
.
├── main.tf                 # Root configuration calling the VPC module and configuring the S3 backend
├── variables.tf            # Root-level input variables
├── terraform.tfvars        # Variable values for deployment (gitignored if sensitive)
└── modules/
    └── vpc/
        ├── vpc-module.tf   # AWS VPC resource definitions
        ├── variables.tf    # Module-level input variables
        └── versions.tf     # Required Terraform and AWS provider versions
```

## Prerequisites

* [Terraform](https://hashicorp.com) `>= 1.10.0` (required for S3 `use_lockfile` state locking)
* [AWS CLI](https://amazon.com) configured with valid credentials (`aws configure` or environment variables)
* An existing AWS S3 bucket for storing remote Terraform state

## Backend Configuration

Remote state is stored in Amazon S3 with S3-native state locking enabled (`use_lockfile = true`). Update the `backend "s3"` block in `main.tf` (or pass a `-backend-config` file) with your bucket details:

```hcl
terraform {
  backend "s3" {
    bucket       = "your-terraform-state-bucket"
    key          = "tfstate-file/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
```

## Usage

1. **Clone the repository:**
   ```bash
   git clone https://github.com<your-repo-name>.git
   cd <your-repo-name>
   ```

2. **Configure your variables:**
   Create or update `terraform.tfvars` in the root directory:
   ```hcl
   vpc_name       = "my-private-vpc"
   vpc_cidr_block = "192.168.0.0/24"
   ```

3. **Initialize Terraform:**
   ```bash
   terraform init
   ```

4. **Preview the execution plan:**
   ```bash
   terraform plan
   ```

5. **Apply the configuration:**
   ```bash
   terraform apply
   ```

## Module Inputs (`modules/vpc`)

| Name | Description | Type | Required |
|------|-------------|------|:--------:|
| `vpc_name` | Name tag applied to the AWS VPC | `string` | Yes |
| `vpc_cidr_block` | IPv4 CIDR block for the VPC (e.g., `192.168.0.0/24`) | `string` | Yes |

## Module Outputs (`modules/vpc`)

| Name | Description |
|------|-------------|
| `vpc_id` | The ID of the created VPC |

## Clean Up

To destroy the provisioned infrastructure and avoid ongoing AWS charges:

```bash
terraform destroy
```
