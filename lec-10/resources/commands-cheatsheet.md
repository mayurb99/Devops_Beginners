# Lecture 10 cheat sheet

```bash
# CloudShell — sudo su, work in /root (same as lecture 9)
sudo su
cd /root
git clone https://github.com/YOUR_GITHUB_USER/Devops_Beginners.git
cd /root/Devops_Beginners

# 1  ECR
aws ecr describe-repositories --repository-names notes-api --region us-east-1
aws ecr create-repository --repository-name notes-api --region us-east-1

# 4  GitHub only reads workflows at the repo root
mkdir -p .github/workflows
cp lec-10/codebase/.github/workflows/ci.yml .github/workflows/ci.yml

# 5
git add .github/workflows/ci.yml
git commit -m "Add lecture 10 CI workflow"
git push

# 6  break then fix  lec-10/codebase/notes-api/tests/test_notes.py
python -m unittest tests/test_notes.py -v    # optional, on a machine with Python
```

Secrets (repo → Settings → Actions): `AWS_ACCESS_KEY_ID` `AWS_SECRET_ACCESS_KEY` `AWS_REGION`

Proof today: green Actions run + ECR tags `l10` and a sha. Not `http://IP:8080/`.

Cleanup: IAM → `lec10-gha` → delete the access key.
