# DEVOPS COURSE CURRICULUM

Beginner-Friendly Learning Plan

**Duration:** 16 lectures × 75 minutes  
**Cloud platform:** Amazon Web Services (AWS) — Free Tier  
**CI/CD:** GitHub Actions (not Jenkins)  
**Continuous example:** notes-api application

## Course Structure

- **Module 1: Foundations — Lectures 1–3**
- **Module 2: AWS and Containers — Lectures 4–6**
- **Module 3: Kubernetes and Terraform — Lectures 7–9**
- **Module 4: CI/CD and Production Operations — Lectures 10–13**
- **Module 5: Security, Cost and Integration — Lectures 14–15**
- **Module 6: Capstone Project — Lecture 16**

## Lecture 1: Introduction to DevOps and Linux
*Module 1: Foundations*

- What DevOps is and why it is needed.
- Software Development Life Cycle (SDLC).
- CI, Continuous Delivery and Continuous Deployment.
- Linux basics: files, directories, commands and permissions.
- Processes, services and application logs.
- Practical: run, stop and troubleshoot a simple service.

## Lecture 2: REST APIs
*Module 1: Foundations*

- HTTP and HTTPS.
- URL, methods, headers and request body.
- GET, POST, PUT, PATCH and DELETE.
- Status codes: 200, 201, 400, 401, 403, 404, 429, 500, 502 and 503.
- JSON payloads.
- API keys, bearer tokens and reading API documentation.
- curl, Postman and a simple AWS CLI call.
- Practical: call notes-api and read the response.

## Lecture 3: Networking
*Module 1: Foundations*

- Beginner path only (no OSI, TCP vs UDP, frames, or routers): DNS, IP (public vs private), port, HTTPS as encrypted HTTP, refused vs timeout vs 403, ping and traceroute.
- Cloud network (same picture on AWS, Azure, GCP): VPC/VNet, CIDR, subnet, route table, Internet Gateway, NAT Gateway (do not create), security group / NSG / VPC firewall, NACL, public vs Elastic IP, VPC endpoints / PrivateLink, flow logs, WAF, load balancer, cloud DNS.
- Region vs Availability Zone (a subnet lives in one AZ on AWS).
- Peering, VPN, Direct Connect / ExpressRoute / Interconnect — names only.
- Why this course uses a public subnet (NAT Gateway is billed).
- No required lab. Lecture 4 is the AWS clicks.

## Lecture 4: AWS Fundamentals
*Module 2: AWS and Containers*

- Short theory on AWS, Azure and GCP (slides mark where a cloud is different).
- Demo (AWS console, buttons only): custom VPC, public and private subnet, IGW, NACL, security groups, NAT Gateway (after proving no internet), two hello-world EC2s behind an ALB, Elastic IP vs ordinary public IP, SSH closed then 22 from My IP, S3, Lambda with S3 trigger.
- Storage created: S3 only. Database, EFS, extra EBS: theory. Fargate in Docker lectures. EKS in Kubernetes lectures (class uses kind).
- Practical: follow lec-04/codebase/aws-lab-instructions.txt, then assignment.md. Delete NAT and the ALB the same day.

## Lecture 5: Docker
*Module 2: AWS and Containers*

- Why containers are needed (same bits on every machine).
- Image vs container. Dockerfile, layers, .dockerignore.
- Why the app must listen on 0.0.0.0 inside Docker (lecture 2 used 127.0.0.1).
- docker build, run, ps, logs, exec, stop, rm. Ports, env, volumes.
- Registries named only (Hub, ECR, Azure/GCP names, and a short Fargate demo are lecture 6).
- Practical: console starts one Amazon Linux EC2 (key, SG, Launch instance); Git Bash SSH; install Docker there; package notes-api; curl /health from a second SSH. Terminate the instance. Assignment: lec-05/assignment.md.

## Lecture 6: Hub, ECR, and Fargate
*Module 2: AWS and Containers*

- Image tags vs `latest`; secrets must not be stored in the image; non-root `USER`. Compose skipped (one service).
- Docker Hub and Amazon ECR: push `notes-api:l6` to both.
- Azure/GCP names only: ACR + Container Apps; Artifact Registry + Cloud Run.
- Fargate (ECS): one task, public subnet + public IP (no NAT), curl `/health` from Windows, CloudWatch logs.
- Practical: `docker build` / `run` on one Amazon Linux EC2; Hub + ECR; Fargate demo; delete service, cluster, ECR, and EC2 the same day (~75 min).
- Lecture 11 project remains one EC2 + GitHub Actions, not Fargate.

## Lecture 7: Kubernetes on EKS
*Module 3: Kubernetes and Terraform*

- After Fargate: one task vs a cluster (many copies, restarts, stable Service URL).
- Cluster: control plane (API server, etcd, scheduler, controller manager) and worker node (kubelet, runtime, Pod).
- Pod, ReplicaSet, Deployment, Service, labels. Service type LoadBalancer (public hostname; you do not click Create load balancer).
- EKS in the AWS console. AKS / GKE named only. Image from ECR (`notes-api:l7`).
- HTML page at `/` (Add note / Show notes). Notes live in process RAM; `replicas: 1` today.
- Practical: new VPC (two public subnets, no NAT) → ECR push → EKS + node group → kubectl in CloudShell → browser URL. Delete the cluster the same day (control plane is billed while it exists).
- Lecture 11 project remains one EC2 + GitHub Actions, not EKS.

## Lecture 8: Kubernetes Administration
*Module 3: Kubernetes and Terraform*

- Same EKS cluster names as lecture 7 (`lec07-eks`). Recreate if deleted. Image `notes-api:l8`.
- `replicas: 2`: two Python lists behind one LoadBalancer URL. Footer Pod name flips. Extra notes can vanish.
- ConfigMap = page title (no new docker build). Secret = dummy token. The HTML page prints both so you can see the app read them. Base64 is not encryption.
- Pending, ImagePullBackOff, CrashLoopBackOff. `kubectl describe` and `logs`. `rollout undo`.
- Requests vs limits (Pending demo). Liveness vs readiness (patch `/health` to `/nope`). RBAC `auth can-i` on a reader ServiceAccount (no second IAM user).
- Helm: same YAML as a chart. Why teams use it for many files and for tools (Prometheus / Ingress) vs copy-paste YAML. Optional `helm install` of notes-api.
- Practical: HTML page, crash states, probe patches, can-i, optional Helm. Delete the cluster the same day.
- Lecture 11 project remains one EC2 + GitHub Actions, not EKS.

## Lecture 9: Terraform
*Module 3: Kubernetes and Terraform*

- Infrastructure as Code (IaC). Console clicks from lectures 4–8 become `.tf` files. **No application deploy today.**
- Building blocks, each with a picture + example: provider, resource, data source, variable (`validation`, tfvars, `-var`, `TF_VAR_`), locals, output, interpolation, `depends_on`, `default_tags`, version constraints, lock file.
- Commands: `fmt`, `init`, `validate`, `plan`, `apply`, `destroy`, `output`, `console`, `state list` / `show` / `rm`, `import`, `plan -replace` (old name: taint).
- Deck first: 1-to-1 beginner — theory, picture, and the line from our files for each idea. Lab uses the same numbers.
- Module: `module "network" { source = "../modules/network" }`. `for_each` on named SG rules (`ssh`/`app`) and on EKS subnets (`a`/`b`). `count` is the anti-pattern.
- Lifecycle: `ignore_changes`, `prevent_destroy`, `create_before_destroy` (already on the SG).
- One architecture, three lanes (codebase for all three): EC2, Fargate (task definition + service), EKS.
- **Apply first (local state):** VPC+SG+IAM+EC2 via the module. Proof is `terraform output` and console Running. No NAT, no RDS, no `docker run`.
- **Then on that stack, one step each:** `output`/`console`/`state list`, drift vs `ignore_changes`, `import`, `plan -replace`, `prevent_destroy`, workspaces on EC2 (no apply — names collide).
- **Then** move state to S3 (`bootstrap/` + `init -migrate-state`). Apply `terraform/workspaces`: one S3 bucket named with `terraform.workspace`; default vs staging shows `ws/staging/` in the state bucket (`workspace_key_prefix`, not the default `env:`).
- Plan `fargate/` and `eks/` — do not apply.
- terraform init, validate, plan, apply and destroy. Destroy `ec2/`, then `bootstrap/` if you created it.
- Lecture 11 project remains one EC2 + GitHub Actions, not Fargate, not EKS.

## Lecture 10: Continuous Integration with GitHub Actions
*Module 4: CI/CD and Production Operations*

- CI vs CD. Workflow, job, step, runner, `on:` / `needs:` / `uses:` / `run:`.
- YAML at the **repo root** `.github/workflows/ci.yml` (nested copy under `lec-10/` is the example).
- `runs-on: ubuntu-latest` — GitHub’s Linux VM has Docker (student Windows does not).
- Unit tests on push and pull_request. `build-and-push` needs tests; PRs test only.
- Same `notes-api` Dockerfile as lectures 5–6. Push `:l10` and `:<sha>` to ECR.
- OIDC is how teams avoid long-lived keys. Lab: IAM user `lec10-gha` + GitHub Secrets, then **delete the access key**.
- Practical: one green run, one red test (build skipped), images in ECR. No `docker run`. Lecture 11 pulls `:l10` onto one EC2.

## Lecture 11: Continuous Deployment with GitHub Actions
*Module 4: CI/CD and Production Operations*

- Deploy job after a green CI run.
- Pull the image from ECR and run it on the one EC2 instance.
- Health checks.
- Rollback to the previous image tag.
- No Jenkins, no ECS Fargate and no Application Load Balancer in this course.
- Practical: deploy notes-api to the micro instance and roll back a bad tag.

## Lecture 12: Monitoring and Logging
*Module 4: CI/CD and Production Operations*

- Why monitoring is important.
- Health endpoint vs process is running.
- docker logs and application logs on the instance.
- Introduction to Amazon CloudWatch, with short log retention.
- kubectl logs and events on kind.
- Basic metrics and alarms.
- Practical: break the app and find the failure in the logs.

## Lecture 13: Troubleshooting
*Module 4: CI/CD and Production Operations*

- Debug order: is it running, port, IAM, image, logs, disk, DNS.
- Security group closed.
- Instance stopped.
- Wrong pipeline secret (403).
- CrashLoopBackOff on kind.
- Bad image tag.
- Practical: break the app on purpose and restore service.

## Lecture 14: Security and Cost Management
*Module 5: Security, Cost and Integration*

- Least-privilege IAM for this pipeline.
- Stop vs terminate vs terraform destroy.
- Why this course does not use EKS, NAT Gateway, ALB or RDS.
- AWS Budgets and common cloud cost traps.
- Packer and Ansible: names only, not a lab.
- Practical: review Free Tier usage and tighten one IAM permission.

## Lecture 15: Integration
*Module 5: Security, Cost and Integration*

- Full path once, with no new tools.
- Terraform apply of the tiny stack.
- GitHub Actions CI and CD.
- curl the application on EC2.
- Helm on kind.
- One failure and one rollback.
- Practical: rehearsal of the capstone checklist.

## Lecture 16: End-to-End DevOps Project: notes-api
*Module 6: Capstone Project*

- Objective: demonstrate the complete application delivery lifecycle using only concepts already covered.
- Run GitHub Actions tests, build the Docker image and store it in Amazon ECR.
- Deploy the container to the Free Tier EC2 instance.
- Run the same application on kind with Helm.
- Use logs to inspect health and errors.
- Simulate a failed deployment and roll back to the previous version.
- terraform destroy and confirm the instance is gone.
- Expected outcome: demonstrate the working application and explain how code reaches the server, how infrastructure is managed, and how failures are diagnosed.
