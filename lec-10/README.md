# Lecture 10 — Continuous Integration with GitHub Actions

Module 4: CI/CD and Production Operations.

**Read the deck first.** Every idea has a picture, a short theory, and a line from our workflow. Then `codebase/ci-lab-instructions.txt` top to bottom.

This lecture is **CI only**. GitHub tests, builds, and pushes `notes-api` to ECR. We do not `docker run`. We do not open a URL. That is lecture 11.

**Architecture:** `resources/lecture-10-architecture.png`

**Lab order**
1. Region, ECR repo `notes-api`  
2. IAM user `lec10-gha` (ECR push only) + access key  
3. Three GitHub Secrets  
4. Copy `ci.yml` to the **repo root** `.github/workflows/`  
5. Push — watch test then build-and-push  
6. Break a test, see the skipped build, fix it  
7. ECR tags `l10` and the git sha  
8. Delete the access key  

Windows has no Docker Desktop. The GitHub runner is Linux and already has Docker.

All commands (including `git clone`) are CloudShell: `sudo su`, work under `/root`, same as lecture 9.

Lecture 11 pulls `:l10` onto one EC2.

## Folder

```text
lec-10/
├── README.md
├── assignment.md
├── presentation/lec-10-github-actions-ci.pptx
├── codebase/
│   ├── ci-lab-instructions.txt
│   ├── iam-ecr-push.json
│   ├── .github/workflows/ci.yml   copy this to the repo root
│   └── notes-api/
└── resources/
    ├── lecture-10-architecture.png
    ├── commands-cheatsheet.md
    └── interview-questions.md
```
