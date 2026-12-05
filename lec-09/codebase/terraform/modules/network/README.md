# network module

VPC, one public subnet, IGW, route, security group. Ingress rules use `for_each` with keys `ssh` and `app` (two named doors — we do not run an app today).

Called from `../../ec2` as `module "network"`. Do not apply this folder by itself.
