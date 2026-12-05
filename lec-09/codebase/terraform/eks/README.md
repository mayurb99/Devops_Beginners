# EKS stack — plan only

This is lectures 7–8 as Terraform: VPC (two public subnets via `for_each` keys `a` / `b`), cluster role, node role, cluster, node group.

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
```

**Do not `terraform apply` in class.** The control plane is about 0.10 USD per hour even with zero Pods. Creating the cluster also takes 10–15 minutes — the rest of the lecture.

After a real apply (not today) you would still `kubectl apply` the YAML in `lec-07/codebase/k8s/`. This folder does not deploy notes-api. Lecture 9 is Terraform only.

Lecture 11 is still one EC2 + GitHub Actions, not EKS.
