variable "ports" {
  type    = list(number)
  default = [22, 5000]
}

variable "ami_id" {
  type    = string
  default = "ami-000d209a4fc9822c4"
}

variable "itype" {
  type    = string
  default = "t3.micro"
}

variable "admin_cidr" {
  type        = string
  description = "Your public IP address in CIDR notation"
}