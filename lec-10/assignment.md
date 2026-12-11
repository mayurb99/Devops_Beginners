# Lecture 10 assignment

Follow `codebase/ci-lab-instructions.txt` in order. Deleting the access key is part of the grade.

---

## Steps 1–3

Region:  
ECR repository URI:  

IAM user name:  
Which policy did you attach (name)? Why not `AdministratorAccess`?

Paste the **names** of the three GitHub Secrets (not the values).

---

## Step 4 — the workflow file

Where must `ci.yml` live for GitHub to run it?  
Paste the `on:` block.  
What does `runs-on: ubuntu-latest` give you that your Windows laptop does not?  
What does `needs: test` do?

---

## Steps 5–6

Paste a link to one **green** Actions run.  
After you changed `1` to `99`, was `build-and-push` red, green, or skipped? Why?

---

## Step 7

Paste the two image tags you saw in ECR (`l10` and a sha).  
Did you `docker run`? (Must be no.)

---

## Spoken

CI in one sentence.  
OIDC vs the access key you used today, in one sentence.  
Lecture 11: what happens to `:l10`?

---

## Cleanup (tick)

- [ ] Access key on `lec10-gha` is deleted
- [ ] GitHub Secrets removed (or I own this repo alone)
- [ ] I did not `docker run` notes-api
- [ ] I did not launch Fargate, EKS, or an extra EC2 for this lecture
