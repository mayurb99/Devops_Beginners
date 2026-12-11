# Lecture 10 — answers you can say

**What is CI?**  
On every push, run tests and build the image. Store it (ECR). Do not run it on a server yet.

**Workflow / job / step / runner?**  
The YAML file. A group of steps. One `run:` or `uses:`. The VM GitHub starts (`ubuntu-latest`).

**Why ubuntu-latest?**  
It already has Docker. My Windows laptop does not (no Docker Desktop in this course).

**`needs: test`?**  
`build-and-push` waits. If tests fail, the image is not pushed.

**Why copy ci.yml to the repo root?**  
GitHub only reads `.github/workflows/` at the root. A copy under `lec-10/` is just the example.

**ECR vs Docker Hub?**  
ECR is in my AWS account, same Region as lecture 11’s EC2. Hub is public Docker’s registry (lecture 6).

**Secrets?**  
Values in GitHub Settings. The YAML only names them. Same idea as `terraform.tfvars` — not committed.

**OIDC vs access key?**  
OIDC: GitHub mints a short token that says this repo, this workflow, this branch. AWS has a role that trusts that token and hands the job temporary keys. Today we used a short-lived access key on `lec10-gha` and deleted it.

**Lecture 11?**  
Pull `notes-api:l10` onto one EC2 and `docker run`.
