# Deploy WordPress on AWS Using Terraform

## Project Overview

This project demonstrates the automated deployment of a WordPress website on Amazon Web Services (AWS) using Terraform and Infrastructure as Code (IaC).

The infrastructure is organised into reusable Terraform modules for networking, security and EC2 provisioning. WordPress and its required dependencies are automatically installed using an EC2 User Data script.

## Project Objectives

- Deploy AWS infrastructure using Terraform.
- Implement a modular Infrastructure as Code architecture.
- Configure a custom VPC and public subnet.
- Implement network security using AWS Security Groups.
- Provision an Ubuntu EC2 instance.
- Automate WordPress installation using Cloud-init.
- Provide a publicly accessible WordPress website.
- Manage infrastructure throughout its lifecycle.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Amazon EC2 | Virtual server |
| Amazon VPC | Virtual networking |
| Amazon EBS | Persistent block storage |
| Ubuntu 24.04 | Operating system |
| Apache | Web server |
| MariaDB | Database server |
| PHP | Application runtime |
| WordPress | Content management system |
| Bash | Installation automation |
| Cloud-init | Instance initialisation |
| Git and GitHub | Version control and documentation |

## Architecture

```mermaid
flowchart TD
    U["Internet Users"]
    A["Administrator"]
    IGW["Internet Gateway"]

    subgraph AWS["AWS Cloud - eu-west-2"]
        subgraph VPC["VPC - 10.0.0.0/16"]
            RT["Public Route Table"]

            subgraph SUBNET["Public Subnet - 10.0.1.0/24"]
                SG["Security Group"]

                subgraph EC2["EC2 - Ubuntu 24.04 - t3.micro"]
                    AP["Apache Web Server"]
                    WP["WordPress / PHP"]
                    DB["MariaDB Database"]
                    EBS["Encrypted GP3 EBS Volume"]

                    AP --> WP
                    WP --> DB
                    DB --- EBS
                end

                SG --> EC2
            end

            RT --- SUBNET
        end
        IGW --- RT
    end

    U -->|HTTP Port 80| IGW
    A -->|SSH Port 22 - Restricted IP| IGW
```

The infrastructure consists of:

- A custom VPC with CIDR block 10.0.0.0/16.
- A public subnet with CIDR block 10.0.1.0/24.
- An Internet Gateway.
- A public route table.
- An AWS Security Group.
- An Ubuntu EC2 t3.micro instance.
- An encrypted GP3 EBS root volume.
- Apache, PHP, MariaDB and WordPress.

All infrastructure is deployed in the AWS Europe (London) region, eu-west-2, by default.

## Terraform Module Structure

### Networking Module

Responsible for creating the VPC, public subnet, Internet Gateway, route table and route table association.

### Security Module

Responsible for configuring network access through an AWS Security Group.

HTTP traffic is permitted on port 80, while SSH access on port 22 is restricted to an authorised IP address.

### EC2 Module

Responsible for provisioning the Ubuntu EC2 instance, SSH key pair, encrypted storage and automated WordPress installation.

## Project Structure

```text
terraform-aws-wordpress/
├── .gitignore
├── .terraform.lock.hcl
├── README.md
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── versions.tf
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── security/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── ec2/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── user_data.sh
└── screenshots/
```

## Prerequisites

- AWS account
- Configured AWS CLI credentials
- Terraform 1.5 or later
- Git
- SSH client
- Linux or Windows Subsystem for Linux (WSL)

## Deployment Instructions

### Generate an SSH Key

```bash
ssh-keygen -t ed25519 -f ~/.ssh/terraform-wordpress
```

### Configure Terraform Variables

Create a local `terraform.tfvars` file:

```hcl
aws_region   = "eu-west-2"
project_name = "terraform-wordpress"
ssh_cidr     = "YOUR_PUBLIC_IP/32"
```

### Initialise Terraform

```bash
terraform init
```

### Format Configuration

```bash
terraform fmt -recursive
```

### Validate Configuration

```bash
terraform validate
```

### Generate Deployment Plan

```bash
terraform plan -out=deployment.tfplan
```

### Deploy Infrastructure

```bash
terraform apply deployment.tfplan
```

### Retrieve Website URL

```bash
terraform output -raw website_url
```

Open the generated URL in a web browser to access WordPress.

## Automated WordPress Installation

The EC2 User Data script performs the following tasks:

- Updates Ubuntu package repositories.
- Installs Apache, PHP and MariaDB.
- Creates the WordPress database and database user.
- Generates a random database password.
- Downloads and extracts WordPress.
- Configures database connectivity.
- Configures file ownership and permissions.
- Restarts Apache.

## Security Considerations

- SSH access restricted to an authorised IP address.
- SSH key-based authentication.
- Encrypted EBS root volume.
- IMDSv2 enforced.
- Randomly generated database password.
- Restricted WordPress configuration file permissions.
- Sensitive Terraform files excluded from version control.

This project is intended for educational and demonstration purposes. A production deployment would require additional security, availability and operational controls.

## Infrastructure Cleanup

## Deployment Evidence

### Terraform Deployment

![Terraform Apply]![alt text](image-8.png)

### WordPress Installation

![WordPress Installation]![alt text](image-7.png)

### WordPress Administration Dashboard

![WordPress Dashboard]![alt text](image-9.png)


### AWS VPC

![VPC]![alt text](image-6.png)

### Public Subnet

![Public Subnet]![alt text](image-5.png)

### Internet Gateway

![Internet Gateway]![alt text](image-4.png)

### Public Route Table

![Route Table]![alt text](image-3.png)

### Security Group Inbound Rules

![Inbound Rules]![alt text](image-2.png)

### Security Group Outbound Rules

![Outbound Rules]![alt text](image-1.png)

### EC2 Instance

![EC2 Instance]![alt text](image.png)

## Troubleshooting and solutions 

During the development and deployment of this project,
several technical issues were encountered and resolved.

| Issue | Cause | Solution |
|---|---|---|
| Module not installed | Terraform modules were not initialised | Executed terraform init |
| Unsupported argument | Input variables were missing from child modules | Declared the required module variables |
| Invalid AWS region configuration | Incorrect variable reference | Corrected the provider configuration |
| Invalid SSH CIDR | Public IP address was missing CIDR notation | Added /32 to restrict SSH access to a single IP address |



## Future Improvements

- Implement HTTPS using TLS certificates.
- Introduce an Application Load Balancer.
- Migrate the database to Amazon RDS.
- Deploy resources across multiple Availability Zones.
- Implement Auto Scaling.
- Configure remote Terraform state.
- Introduce GitHub Actions for CI/CD.
- Implement monitoring using Amazon CloudWatch.
- Configure automated backups.

## Skills Demonstrated

- Infrastructure as Code
- Terraform module development
- AWS cloud networking
- Linux server administration
- Cloud security fundamentals
- Bash scripting
- Infrastructure provisioning
- Application deployment
- Troubleshooting and validation
- Git version control
