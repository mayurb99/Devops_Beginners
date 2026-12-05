# EC2 stack — apply this in class

Terraform only. No docker run. No browser app.

First apply uses **local** state. Step 12 of the lab moves state to S3.

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
