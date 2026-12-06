# Lecture 9 — Terraform

Module 3: Kubernetes and Terraform.

**Read the deck first.** Every idea has a picture, a short theory, and an example from our files, in the same order as the lab. Then `codebase/terraform-lab-instructions.txt` top to bottom.

This lecture is **Terraform only**. We apply one EC2 stack. We do not `docker run` and we do not open notes-api.

**Architecture:** `resources/lecture-9-architecture.png` — three lanes, apply lane 1.

**Lab order (do not skip ahead)**
1. Region, key, IP  
2. CloudShell as **root** (`sudo su`, work in `/root` — normal user home is too small), **files tour**, `fmt`  
3. One `terraform.tfvars` (and how else a variable can be set)  
4. `init` → `validate` → `plan` (point at data, module, `for_each` names)  
5. `apply` — console Running + tags. No app.  
6. `output` / `terraform console` / `state list` / `show`  
7. Drift, then `ignore_changes`  
8. `import`  
9. `plan -replace` (do not apply)  
10. `prevent_destroy` (destroy must fail, then turn it off)  
11. Workspaces on EC2 — look, do not apply (IAM names collide)  
12. Move state to S3 (bootstrap + migrate)  
13. `terraform/workspaces` — one S3 bucket; apply `default` and `staging`; see `env:/staging/` in the state bucket  
14. Plan Fargate and EKS — no apply  
15. Destroy (workspaces both, then ec2, then bootstrap)

Lecture 11 is still one EC2 + GitHub Actions.

## Folder

```text
lec-09/
├── README.md
├── assignment.md
├── presentation/lec-09-terraform.pptx
├── codebase/
│   ├── terraform-lab-instructions.txt
│   ├── notes-api/             not used today
│   └── terraform/
│       ├── modules/network/   called by ec2/ — do not apply
│       ├── ec2/               APPLY (steps 3–11, 15)
│       ├── bootstrap/         APPLY in step 12; destroy last
│       ├── workspaces/        APPLY in step 13 (one bucket per workspace)
│       ├── fargate/           PLAN in step 14
│       └── eks/               PLAN in step 14
└── resources/
    ├── lecture-9-architecture.png
    ├── commands-cheatsheet.md
    └── interview-questions.md
```
