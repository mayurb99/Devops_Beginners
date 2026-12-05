# VARIABLE = input. Fill terraform.tfvars from terraform.tfvars.example.
# type / default / validation / description are all part of the same idea.

variable "region" {
  description = "Same Region as lectures 4–8. Example: ap-south-1"
  type        = string
}

variable "name_prefix" {
  type    = string
  default = "lec09"
}

variable "vpc_cidr" {
  type    = string
  default = "10.9.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.9.1.0/24"
}

variable "key_name" {
  description = "EC2 key pair name in the console (not the .pem filename)"
  type        = string
}

variable "my_ip" {
  description = "Your public IP as x.x.x.x/32"
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip, 0)) && endswith(var.my_ip, "/32")
    error_message = "my_ip must be a single address with /32, like 203.0.113.20/32."
  }
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

# Still passed into the module so for_each has two named doors (ssh + app).
# We do not run an application on that port today.
variable "app_port" {
  type    = number
  default = 8080
}
