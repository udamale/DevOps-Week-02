variable "vpd_cidr_block" {
  description = "AWS VPC cidr block range"
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnet1_cidr" {
  type = string
  default = "10.0.0.0/24"
}

variable "public_subnet2_cidr" {
  type = string
  default = "10.0.1.0/25"
}
variable "private_subnet1_cidr" {
  type = string
  default = "10.0.2.0/24"
}