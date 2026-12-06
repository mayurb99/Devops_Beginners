variable "region" {
  description = "Same Region as terraform/ec2"
  type        = string
}

variable "name_prefix" {
  type    = string
  default = "lec09"
}
