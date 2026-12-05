# IAM objects so you see Terraform create a role, an attachment, and a profile.
# Lecture 6 used this pattern for ECR. Today we do not docker pull.
# There are still no access keys on the box.

resource "aws_iam_role" "ec2" {
  name = "${var.name_prefix}-ec2-ecr"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ecr" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}

resource "aws_iam_instance_profile" "ec2" {
  name = "${var.name_prefix}-ec2-ecr"
  role = aws_iam_role.ec2.name
}
