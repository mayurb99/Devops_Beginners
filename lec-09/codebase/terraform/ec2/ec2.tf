# One Amazon Linux 2023 micro. Today we only create the box.
# We do not install Docker and we do not run notes-api.

# DATA SOURCE = look up something AWS already has. We did not create this AMI.
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# RESOURCE = we create it. ami = interpolation: take the id the data source found.
resource "aws_instance" "app" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  subnet_id              = module.network.public_subnet_id
  vpc_security_group_ids = [module.network.app_sg_id]
  # Name of an existing key pair in THIS Region (console → Key Pairs).
  # Terraform does not create the .pem. See lab step 1.
  key_name             = var.key_name
  iam_instance_profile = aws_iam_instance_profile.ec2.name

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = merge(local.common_tags, {
    Name = "${local.name}-app"
  })

  # create_before_destroy = true is on the SG in modules/network, not here.
  # Lab step 7:  add  lifecycle { ignore_changes = [tags] }
  # Lab step 10: add  prevent_destroy = true  inside that block, then remove both.
}
