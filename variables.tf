variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "subnet_a_cidr" {
  description = "CIDR block for Subnet A"
  type        = string
}

variable "subnet_b_cidr" {
  description = "CIDR block for Subnet B"
  type        = string
}

variable "web_port" {
  description = "Custom port for Apache"
  type        = number
}

variable "server_name" {
  description = "Apache ServerName"
  type        = string
}

variable "doc_root" {
  description = "Apache DocumentRoot"
  type        = string
}