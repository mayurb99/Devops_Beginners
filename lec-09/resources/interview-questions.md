# Lecture 9 — answers you can say

**What is Terraform?**  
Files that create, change, or delete cloud objects. `plan` before `apply`. `fmt` only rewrites the files.

**Provider / resource / data / variable / locals / output?**  
Provider = plugin (`aws`). Resource = we create it. Data = we look it up (AMI). Variable = input. Locals = named values computed from variables. Output = printed after apply.

**Interpolation?**  
`${local.name}-app` or `data.aws_ami.al2023.id`. Terraform builds a graph from those references. Filename order does not matter.

**What is a module?**  
A folder you call with `module "network" { source = "../modules/network" }`. Reuse without copy-paste. `cd` into three stacks is not a module.

**for_each vs count?**  
`for_each` uses names (`["ssh"]`, `["app"]`, subnet `["a"]`). `count` uses `[0]` `[1]`. Delete item 0 and everything after it shifts — that is the bug. Prefer `for_each` for maps of named things.

**State? Remote backend? Lock?**  
State maps `aws_instance.app` → `i-0abc`. We put it on S3 so two laptops share it. DynamoDB (LockID) stops two applies at once. `backend.tf` cannot use variables because Terraform reads it at `init` first. Do not git add tfstate.

**validation?**  
`my_ip` must be `x.x.x.x/32`. `terraform validate` does not read tfvars (and has no `-var-file` on this CLI), so it can still say Success. `terraform plan` is what fails without `/32`.

**default_tags?**  
Stamped on every taggable object from the provider block. Resource `tags` can add more (`Name`, `ManagedBy`).

**Drift vs ignore_changes?**  
Drift = console ≠ file. Default: plan puts the file back. `ignore_changes = [tags]` means Terraform will not fight those fields. Use it when another tool owns the tags, not as an excuse to click.

**prevent_destroy / create_before_destroy?**  
`prevent_destroy` makes destroy fail — production EIP or a disk you must not drop. `create_before_destroy` on the SG makes a new SG before deleting the old one so the instance is never left with zero doors.

**import?**  
AWS already has the object; state does not. `terraform import aws_instance.app i-…` attaches it. After `state rm`, apply would have created a second instance.

**taint vs -replace?**  
Old command `terraform taint` marked an object for recreate. Today: `terraform plan -replace=aws_instance.app`. Same idea. We did not apply it.

**Workspaces?**  
A second state for the same files (`default` vs `staging`). Apply on staging would create a second VPC. IAM names in the file do not change, so they can collide. Teams here use two S3 keys or two folders instead.

**Lock file?**  
`.terraform.lock.hcl` is the exact provider version + checksum after `init`. Different from state. Different from `backend.tf`.

**Provisioners?**  
`remote-exec` / `local-exec` run scripts after create. We do not use them. If you need software on a box, later lectures use user_data or a pipeline — not a provisioner.

**Task definition?**  
The Fargate recipe (image, CPU, port). Service keeps N copies. Plan only today. We did not start a task.

**Project?**  
Lecture 11 is one EC2 + GitHub Actions. Not Fargate. Not EKS.
