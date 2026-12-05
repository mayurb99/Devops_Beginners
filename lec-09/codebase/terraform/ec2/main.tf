# Root module. It CALLS the network module — it does not copy vpc.tf again.
# Helm in lecture 8 was “same YAML in a folder.” This is that idea for AWS objects.
#
# locals = named values computed from variables. Not inputs. Not printed unless
# you also make an output. Used below in tags, and inside modules/network.

locals {
  name = var.name_prefix
  common_tags = {
    Lecture   = "09"
    ManagedBy = "terraform"
    Stack     = "ec2"
  }
}

module "network" {
  source = "../modules/network"

  name_prefix        = var.name_prefix
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  my_ip              = var.my_ip
  app_port           = var.app_port
}
