# Child module. The root folder calls this with:
#   module "network" { source = "../modules/network"  ... }
# You do not terraform apply inside this folder.

data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  name = var.name_prefix
  # Named doors. for_each uses the keys (ssh, app) — not [0] and [1].
  ingress = {
    ssh = {
      from_port = 22
      to_port   = 22
      cidr      = var.my_ip
      desc      = "SSH from my laptop"
    }
    app = {
      from_port = var.app_port
      to_port   = var.app_port
      cidr      = "0.0.0.0/0"
      desc      = "named TCP door (for_each demo - no app today)"
    }
  }
}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${local.name}-vpc"
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${local.name}-igw" }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone       = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "${local.name}-public"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = {
    Name = "${local.name}-public-rt"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_security_group" "app" {
  name        = "${local.name}-app"
  description = "Lecture 9 SSH from my IP, plus a named app port for for_each"
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "${local.name}-app-sg"
  }

  # New SG first, then drop the old one — the instance is never left with zero SGs.
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "this" {
  for_each          = local.ingress
  security_group_id = aws_security_group.app.id
  ip_protocol       = "tcp"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  cidr_ipv4         = each.value.cidr
  description       = each.value.desc
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.app.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
  description       = "Out to the internet"
}
