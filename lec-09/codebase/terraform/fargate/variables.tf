variable "region" {
  description = "Same Region as the EC2 folder"
  type        = string
}

variable "name_prefix" {
  type    = string
  default = "lec09"
}

variable "image" {
  description = "ECR URI including tag. Plan does not pull it. Example below is a placeholder."
  type        = string
  default     = "123456789012.dkr.ecr.ap-south-1.amazonaws.com/notes-api:l9"
}

variable "app_port" {
  type    = number
  default = 8080
}

variable "cpu" {
  description = "Fargate CPU units. 256 = 0.25 vCPU (same as lecture 6 console)"
  type        = string
  default     = "256"
}

variable "memory" {
  description = "Fargate memory in MiB. 512 = 0.5 GB"
  type        = string
  default     = "512"
}
