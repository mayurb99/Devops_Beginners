# Lecture 9 cheat sheet

Same order as the lab. Stay in `terraform/ec2` until step 12. Step 13 is `terraform/workspaces`. No docker run today.

CloudShell: **`sudo su` first**. Work under `/root`, not `/home/cloudshell-user` (that home is ~1 GB and `init` will fill it). Prompt must be `root@`. Do not `exit` until destroy is done.

```bash
# 2  CloudShell as root + files
sudo su
whoami                                          # root
cd /root
git clone https://github.com/mayurb99/Devops_Beginners.git
cd /root/Devops_Beginners/lec-09/codebase/terraform/ec2
# terraform missing?
#   curl -sLo /tmp/terraform.zip https://releases.hashicorp.com/terraform/1.9.8/terraform_1.9.8_linux_amd64.zip
#   unzip -o /tmp/terraform.zip -d /usr/local/bin && chmod +x /usr/local/bin/terraform
ls
terraform fmt
terraform fmt -check

# 3  variables
cp terraform.tfvars.example terraform.tfvars
# other ways (not required):  -var 'region=us-east-1'   TF_VAR_region=us-east-1

# 4–5  local apply
terraform init                 # provider + lock file + module
terraform validate             # files parse — does NOT read tfvars (no -var-file on this CLI)
terraform plan                 # loads tfvars; my_ip must be /32
terraform plan -out=tfplan     # look for data, module.network, ["ssh"] ["app"]
terraform apply tfplan

# 6  output / console / state
terraform output
terraform output -raw public_ip
terraform console              # local.name   var.region   then Ctrl+D
terraform state list
terraform state show aws_instance.app

# 7–10  still this stack
terraform plan                          # after a console tag change
terraform state rm aws_instance.app     # then import — do not apply the create
terraform import aws_instance.app i-...
terraform plan -replace=aws_instance.app   # do not apply

# 11  workspaces on EC2 — do not apply staging
terraform workspace new staging
terraform workspace select default
terraform workspace delete staging

# 12  remote state
cd ../bootstrap && terraform apply
cd ../ec2
cp backend.tf.example backend.tf
terraform init -migrate-state

# 13  workspaces you CAN apply (one S3 bucket)
cd ../workspaces
cp backend.tf.example backend.tf   # same bucket/table as ec2, different key
terraform init
terraform apply                    # default → lec09-ws-default-…
terraform workspace new staging
terraform apply                    # staging → lec09-ws-staging-…
# Console, STATE bucket:  lec09/workspaces/terraform.tfstate
#                         env:/staging/lec09/workspaces/terraform.tfstate

# 14  plan only — no app
cd ../fargate && terraform plan
cd ../eks && terraform plan

# 15
cd ../workspaces
terraform workspace select staging && terraform destroy
terraform workspace select default && terraform destroy
terraform workspace delete staging
cd ../ec2 && terraform destroy
cd ../bootstrap && terraform destroy    # last, if you did 12
```

Proof today: `terraform output` + console instance **Running**. Not `http://PUBLIC_IP:8080/`.
