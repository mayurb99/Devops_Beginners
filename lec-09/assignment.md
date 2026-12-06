# Lecture 9 assignment

Follow `codebase/terraform-lab-instructions.txt` in order. Cleanup is part of the grade.
Today is **Terraform only**. There is no application URL to paste.

---

## Step 1 — Region, key, IP

Region:  
Key pair **name** (console, no `.pem`):  
`my_ip` with `/32`:  

Why did Terraform not create the `.pem`?

---

## Step 2 — Files tour

Point at one line in **our** repo for each word (file + line idea is enough):

| Word | File you opened | What the line does |
| --- | --- | --- |
| provider | `versions.tf` | |
| `required_version` / `required_providers` | `versions.tf` | |
| `default_tags` | `versions.tf` | |
| variable + `validation` | `variables.tf` | |
| locals | `ec2/main.tf` | |
| data source | `ec2.tf` | |
| resource | `ec2.tf` | |
| interpolation (`${}` or `.id`) | `ec2.tf` | |
| module | `ec2/main.tf` | |
| output | `outputs.tf` | |
| `for_each` | `modules/network/main.tf` | |
| `create_before_destroy` | `modules/network/main.tf` | |

What does `terraform fmt` change? What does it **not** do?

---

## Steps 3–5 — variables, init, plan, apply

Paste your `terraform.tfvars` **without** inventing a second secrets file (region, key_name, my_ip only).  

What happened when `my_ip` had no `/32` on `terraform validate` vs `terraform plan`? (If you skipped the demo, write why `validate` can still say Success.)

`terraform init` — which plugin was downloaded? What is `.terraform.lock.hcl`?

Paste the plan lines that prove:

- a **data** source (AMI or AZs)
- `module.network`
- `for_each` names `["ssh"]` and `["app"]` (not `[0]` `[1]`)
- `aws_instance.app`

Paste:

```
public_ip        =
instance_id      =
vpc_id           =
name_from_local  =
```

Console: instance state? Which tags did you see (`Lecture`, `Stack`, `ManagedBy`, `Name`)?

---

## Step 6 — output, console, state

Paste `terraform output` (or the four values).  
What did you type inside `terraform console` for `local.name`?  
Paste `terraform state list` (or the lines with `module.network` and `["ssh"]`).  
After step 5, where did `terraform.tfstate` live?

---

## Steps 7–11 — still that stack

**Drift:** what did `plan` want after you changed the Name tag?  
After `ignore_changes = [tags]`, what did `plan` do?

**import:** after `state rm`, was the EC2 still running? What would `apply` have done?  
After `import`, was the plan `0 to add`? What was the 1 in-place change (`user_data_replace_on_change` / volume tags)?  
What command attached it again?

**replace:** what did `plan -replace=aws_instance.app` show? Did you apply it?  
How is that different from `create_before_destroy` on the SG?

**prevent_destroy:** what happened when it was on? Did you turn it off?

**workspaces (EC2, step 11):** what did the `staging` plan want to create? Did you apply it?  
Why can two workspaces still collide on the IAM role name `lec09-ec2-ecr`?

---

## Step 12 — remote state

After migrate, where did state live?  
What is the DynamoDB table for?  
Why can `backend.tf` **not** use `var.region` or `terraform.tfvars`?

If you skipped this step, write why.

---

## Step 13 — workspaces you can apply (`terraform/workspaces`)

What did `terraform output workspace` print on `default` vs `staging`?  
Paste both bucket names. Why did they not collide?  
In the **state** bucket (from bootstrap), what two object keys did you see?  
(`lec09/workspaces/terraform.tfstate` and `env:/staging/…`)

---

## Step 14 — the other two lanes (plan only)

Task definition in one sentence.  
EKS subnet addresses: `["a"]` / `["b"]` or `[0]` / `[1]`?  
Did you apply `fargate/` or `eks/`? (Must be no.)

Lecture 11: EKS, Fargate, or one EC2?

---

## Cleanup (tick)

- [ ] `terraform destroy` in `workspaces/` for **staging** and **default**
- [ ] `terraform destroy` in `ec2/` finished
- [ ] `bootstrap/` destroyed (or I skipped step 12)
- [ ] `prevent_destroy` is off
- [ ] I did not apply `fargate/` or `eks/`
- [ ] I did not apply the `staging` workspace in `ec2/`
- [ ] I did not `docker run` notes-api (this lecture is Terraform only)
