

# AWS Infrastructure Automation Using Terraform & GitHub Actions



## 1. Project Overview



This project demonstrates automated AWS infrastructure provisioning using Terraform and GitHub Actions.



The infrastructure is deployed in the AWS Mumbai region (`ap-south-1`).



The objective is to build secure, scalable, and repeatable AWS infrastructure using Infrastructure as Code (IaC) and CI/CD automation.



## 2. Project Architecture



The deployment workflow follows this sequence:



GitHub Repository  

â†“  

GitHub Actions  

â†“  

Terraform Format  

â†“  

Terraform Init  

â†“  

Terraform Validate  

â†“  

Terraform Plan  

â†“  

Plan Artifact  

â†“  

Manual Approval  

â†“  

Terraform Apply  

â†“  

AWS Infrastructure  

â†“  

Outputs and Validation



## 3. AWS Infrastructure Resources



The project provisions the following AWS resources:



\- Amazon VPC

\- Two public subnets in separate Availability Zones

\- Internet Gateway

\- Public Route Table

\- Route Table Associations

\- Security Group

\- Ubuntu EC2 Instance

\- Elastic IP

\- Amazon S3 Application Bucket

\- IAM Role

\- IAM Instance Profile



## 4. Terraform Project Structure



```text

project-03-terraform-aws-automation/

â”‚

â”œâ”€â”€ .github/

â”‚   â””â”€â”€ workflows/

â”‚       â””â”€â”€ terraform.yml

â”‚

â”œâ”€â”€ bootstrap/

â”‚   â””â”€â”€ state-bucket/

â”‚       â”œâ”€â”€ main.tf

â”‚       â”œâ”€â”€ variables.tf

â”‚       â”œâ”€â”€ outputs.tf

â”‚       â””â”€â”€ .terraform.lock.hcl

â”‚

â”œâ”€â”€ modules/

â”‚   â”œâ”€â”€ networking/

â”‚   â”‚   â”œâ”€â”€ main.tf

â”‚   â”‚   â”œâ”€â”€ variables.tf

â”‚   â”‚   â””â”€â”€ outputs.tf

â”‚   â”‚

â”‚   â””â”€â”€ compute/

â”‚       â”œâ”€â”€ main.tf

â”‚       â”œâ”€â”€ variables.tf

â”‚       â”œâ”€â”€ outputs.tf

â”‚       â””â”€â”€ userdata.sh

â”‚

â”œâ”€â”€ backend.tf

â”œâ”€â”€ provider.tf

â”œâ”€â”€ main.tf

â”œâ”€â”€ variables.tf

â”œâ”€â”€ outputs.tf

â”œâ”€â”€ s3.tf

â”œâ”€â”€ s3-outputs.tf

â”œâ”€â”€ terraform.tfvars.example

â”œâ”€â”€ .gitignore

â”œâ”€â”€ .terraform.lock.hcl

â””â”€â”€ README.md

```



## 5. Technologies Used



\- Amazon Web Services (AWS)

\- Terraform

\- Git

\- GitHub

\- GitHub Actions

\- AWS IAM

\- AWS S3

\- Linux

\- Nginx



## 6. Terraform Modules



### Networking Module



Responsible for creating:



\- VPC

\- Public subnets

\- Internet Gateway

\- Public route table

\- Route table associations

\- Availability Zone selection



### Compute Module



Responsible for creating:



\- Security Group

\- IAM Role

\- IAM Instance Profile

\- EC2 Instance

\- Elastic IP

\- Nginx installation using User Data



## 7. Terraform Remote State



Terraform remote state is stored in an Amazon S3 bucket.



Security features include:



\- S3 bucket versioning

\- Server-side encryption

\- Public access blocking

\- Bucket ownership controls

\- Native S3 state locking



The state bucket is created separately using the bootstrap configuration.



## 8. Security Implementation



The project follows these security practices:



\- AWS authentication through GitHub OIDC.

\- Separate IAM roles for Terraform Plan and Apply.

\- No hardcoded AWS access keys or secret keys.

\- SSH access disabled by default.

\- Public HTTP access through port 80.

\- EC2 Instance Metadata Service Version 2 required.

\- Encrypted EC2 root volume.

\- S3 public access blocked.

\- Terraform state and saved plans excluded from Git.



## 9. GitHub Actions CI/CD Pipeline



The GitHub Actions workflow automates:



1\. Source code checkout.

2\. AWS authentication through OIDC.

3\. Terraform formatting.

4\. Terraform initialization.

5\. Terraform validation.

6\. Terraform plan generation.

7\. Plan artifact storage.

8\. Manual production approval.

9\. Terraform apply using the approved plan.

10\. Terraform output retrieval.

11\. Infrastructure and application validation.



## 10. Local Setup



### Prerequisites



Install:



\- Terraform CLI

\- AWS CLI

\- Git



### Clone the Repository



```bash

git clone https://github.com/Naveeen9659/terraform-aws-infrastructure-automation.git

cd terraform-aws-infrastructure-automation

```



### Configure Variables



Copy the example variables file:



```bash

cp terraform.tfvars.example terraform.tfvars

```



Update the variable values, including a valid Ubuntu AMI ID for the selected AWS region.



### Authenticate with AWS



Configure AWS credentials using an approved authentication method.



### Initialize Terraform



```bash

terraform init

```



### Format Terraform Files



```bash

terraform fmt -recursive

```



### Validate Configuration



```bash

terraform validate

```



### Generate Deployment Plan



```bash

terraform plan

```



Review the plan before any infrastructure deployment.



Do not run Terraform Apply until the approved deployment workflow is configured.



## 11. Expected Terraform Outputs



The project provides the following outputs:



\- VPC ID

\- VPC CIDR

\- Public Subnet IDs

\- Availability Zones

\- Internet Gateway ID

\- Public Route Table ID

\- Security Group ID

\- IAM Role Name

\- Instance Profile Name

\- EC2 Instance ID

\- Elastic IP

\- Application URL

\- Application S3 Bucket Name



## 12. Application Validation



The EC2 instance installs and starts Nginx using a Terraform User Data script.



The application is accessed through the Elastic IP address.



Expected browser message:



\*\*Application deployed successfully!\*\*



The application URL is provided through Terraform outputs.



## 13. Evidence and Screenshots



Project evidence is maintained in:



`docs/evidence/`



Evidence includes:



\- AWS authentication

\- Terraform initialization and validation

\- S3 remote backend configuration

\- Networking resources

\- Compute resources

\- IAM and OIDC configuration

\- GitHub Actions execution

\- Manual approval

\- Application deployment

\- Infrastructure validation

\- AWS resource cleanup



## 14. Cost Management and Cleanup



AWS resources should be destroyed after project verification when they are no longer required.



The root infrastructure must be destroyed before removing the remote state bucket.



The remote state bucket should be retained until the root Terraform state is no longer required.



Verify AWS resources and billing after cleanup.



## 15. Project Outcome



This project demonstrates practical experience with:



\- Infrastructure as Code

\- AWS infrastructure provisioning

\- Terraform modules

\- Remote state management

\- Secure cloud authentication

\- GitHub Actions CI/CD

\- Manual deployment approval

\- Infrastructure validation

\- Cloud cost management



## 16. Author



Naveen



## 17. Project



AWS Infrastructure Automation Using Terraform & GitHub Actions



