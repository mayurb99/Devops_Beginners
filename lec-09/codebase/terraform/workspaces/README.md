# Workspace demo — one S3 bucket

Same files. Two workspaces = two buckets, because the name includes `terraform.workspace`.

Apply this **after** `bootstrap/` (step 12) so state lives in S3. Then you can see:

```text
s3://lec09-tfstate-…/lec09/workspaces/terraform.tfstate
s3://lec09-tfstate-…/ws/staging/lec09/workspaces/terraform.tfstate
```

`workspace_key_prefix = "ws"` in `backend.tf` (the default is `env:`, which looks ugly in the console). Destroy **both** workspaces before `bootstrap/`.
