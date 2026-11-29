# To-Do List - Jenkins and Terraform

## Overview
A simple To-Do List application demonstrating CI/CD automation and Infrastructure as Code.

## Technologies
- HTML, CSS, JavaScript
- Docker
- Nginx
- Jenkins
- Terraform
- GitHub

## Jenkins Pipeline
1. Checkout source code
2. Build Docker image
3. Test application
4. Deploy container
5. Verify deployment

Jenkins application URL: http://localhost:8085

## Terraform

```bash
cd terraform
terraform init
terraform validate
terraform plan
terraform apply
```

Terraform application URL: http://localhost:8086

## Cleanup

```bash
terraform destroy
```
