variable "vpc_cidr" {
  description = "Cidr block for vpc"
  type = string
  default = "10.0.0.0/16"
}

variable "pub_subnet1_cidr" {
  description = "subnet cidr for public subnet 1"
  type = string
  default = "10.0.1.0/24"
}

variable "pub_subnet2_cidr" {
  description = "subnet cidr for public subnet 2"
  type = string
  default = "10.0.2.0/24"
}

variable "prt_subnet1_cidr" {
  description = "subnet cidr for private subnet 1"
  type = string
  default = "10.0.3.0/24"
}

variable "prt_subnet2_cidr" {
  description = "subnet cidr for private subnet 2"
  type = string
  default = "10.0.4.0/24"
}


variable "prt_subnet1_cidr" {
  description = "subnet cidr for private subnet 3"
  type = string
  default = "10.0.5.0/24"
}