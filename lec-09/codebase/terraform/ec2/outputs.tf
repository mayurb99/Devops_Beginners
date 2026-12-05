# OUTPUT = printed after apply. You read these instead of hunting in the console.

output "public_ip" {
  description = "Public IPv4 of the micro. Proof the instance exists — we do not open an app today."
  value       = aws_instance.app.public_ip
}

output "instance_id" {
  description = "AWS id (i-…). You need this for terraform import in the lab."
  value       = aws_instance.app.id
}

output "vpc_id" {
  description = "Comes from the child module output, not copied from vpc.tf."
  value       = module.network.vpc_id
}

output "ssh_hint" {
  description = "Optional. Git Bash only. We do not SSH in class unless you want to prove the box."
  value       = "ssh -i ~/lec09-terraform.pem ec2-user@${aws_instance.app.public_ip}"
}

output "name_from_local" {
  description = "Same value as local.name — shows that a local can be printed if you wrap it in an output."
  value       = local.name
}
