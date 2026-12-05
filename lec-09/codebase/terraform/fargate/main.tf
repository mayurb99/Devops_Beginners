# Maps 1:1 to lecture 6 console clicks:
#   F1 cluster          → aws_ecs_cluster
#   F2 task definition  → aws_ecs_task_definition  (the recipe: image, CPU, port, env)
#   F3 service          → aws_ecs_service          (keep 1 copy of that recipe running)
#   execution role      → can pull ECR and write CloudWatch logs
#
# Looks up the VPC from terraform/ec2 (tag Name = lec09-vpc).
# That stack must already be applied. We do not use the Default VPC.
# Public IP ON — same trick as lecture 6 (no NAT).

data "aws_vpc" "class" {
  tags = {
    Name = "${var.name_prefix}-vpc"
  }
}

data "aws_subnets" "class" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.class.id]
  }
}

resource "aws_iam_role" "exec" {
  name = "${var.name_prefix}-ecs-exec"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "exec" {
  role       = aws_iam_role.exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

resource "aws_cloudwatch_log_group" "notes" {
  name              = "/ecs/${var.name_prefix}-notes"
  retention_in_days = 1
}

resource "aws_security_group" "fargate" {
  name        = "${var.name_prefix}-fargate-8080"
  description = "Lecture 9 Fargate notes-api - PLAN ONLY in class"
  vpc_id      = data.aws_vpc.class.id

  ingress {
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_ecs_cluster" "this" {
  name = "${var.name_prefix}-cluster"
}

# The recipe. Console called this "task definition family: notes-api".
resource "aws_ecs_task_definition" "notes" {
  family                   = "${var.name_prefix}-notes-api"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.cpu
  memory                   = var.memory
  execution_role_arn       = aws_iam_role.exec.arn

  container_definitions = jsonencode([{
    name      = "notes"
    image     = var.image
    essential = true
    portMappings = [{
      containerPort = var.app_port
      hostPort      = var.app_port
      protocol      = "tcp"
    }]
    environment = [
      { name = "HOST", value = "0.0.0.0" },
      { name = "PORT", value = tostring(var.app_port) }
    ]
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.notes.name
        awslogs-region        = var.region
        awslogs-stream-prefix = "notes"
      }
    }
  }])
}

# Keep desired_count copies of the recipe. Lecture 6 set this to 1.
resource "aws_ecs_service" "notes" {
  name            = "${var.name_prefix}-notes-svc"
  cluster         = aws_ecs_cluster.this.id
  task_definition = aws_ecs_task_definition.notes.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = data.aws_subnets.class.ids
    security_groups  = [aws_security_group.fargate.id]
    assign_public_ip = true
  }
}
