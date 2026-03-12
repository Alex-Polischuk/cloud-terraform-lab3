variable "region" { default = "eu-central-1" }
variable "vpc_cidr" { default = "10.12.0.0/16" }
variable "subnet_a_cidr" { default = "10.12.10.0/24" }
variable "subnet_b_cidr" { default = "10.12.20.0/24" }
variable "web_port" { default = 8081 }
variable "server_name" { default = "var12.local" }
variable "doc_root" { default = "/var/www/site_12" }