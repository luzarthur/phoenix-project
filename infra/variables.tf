variable "project_name" {
  type    = string
  default = "phoenix-project"
}

variable "project_repository" {
  type    = string
  default = "https://github.com/luzarthur/phoenix-project.git"
}

variable "region" {
  type    = string
  default = "us-east-2"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "instance_ami" {
  type    = string
  default = "ami-0f5fcdfbd140e4ab7"
}

variable "instance_type" {
  type    = string
  default = "t3a.micro"
}