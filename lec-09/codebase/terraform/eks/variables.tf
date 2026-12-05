variable "region" {
  type = string
}

variable "name_prefix" {
  type    = string
  default = "lec09"
}

variable "vpc_cidr" {
  type    = string
  default = "10.79.0.0/16"
}

variable "cluster_version" {
  description = "EKS Kubernetes version. Match what the console offered in lecture 7 if you can."
  type        = string
  default     = "1.31"
}
