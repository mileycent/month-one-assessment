# TechCorp Web Application Infrastructure

## Project Overview
This repository contains the Terraform configuration to deploy a highly available, three-tier web application infrastructure on AWS. The architecture is designed for security, scalability, and high availability across multiple Availability Zones.

## Architecture Highlights
* **VPC:** Custom VPC (10.0.0.0/16) with DNS support.
* **Subnets:** 2 Public subnets for the ALB and Bastion; 2 Private subnets for Web and Database servers.
* **Security:** * **Bastion Host:** Acts as a jump box for secure SSH access.
    * **Tiered Security Groups:** Strict traffic flow (Internet -> ALB -> Web -> DB).
* **Load Balancing:** Application Load Balancer (ALB) distributing traffic across two private web instances.
* **Database:** Private PostgreSQL instance.

## Prerequisites
* [Terraform](https://www.terraform.io/downloads.html) installed (v1.0+)
* AWS CLI configured with appropriate credentials.
* An existing AWS Key Pair (e.g., `terrra-key`) in your target region.

## File Structure
```text
terraform-assessment/
├── main.tf                 # Core AWS resource definitions
├── variables.tf            # Variable declarations
├── outputs.tf              # VPC ID, ALB DNS, and Bastion IP
├── terraform.tfvars.example # Template for user variables
├── user_data/
│   ├── web_server_setup.sh  # Apache & SSH configuration
│   └── db_server_setup.sh   # PostgreSQL & SSH configuration
└── README.md               # Setup and deployment guide