# Fargate stack — plan only

This is lecture 6 as Terraform: ECS cluster, **task definition** (the recipe), service (keep 1 task).

```bash
cp terraform.tfvars.example terraform.tfvars
# put your Region and ECR URI
terraform init
terraform plan
```

**Do not `terraform apply` in class.** A running task bills. We also do not open notes-api today — this lecture is Terraform only. Lecture 11 still deploys to the EC2 folder.

`plan` looks up the EC2 VPC by tag `Name = lec09-vpc`. Apply `terraform/ec2` first. **Do not apply this folder.**
