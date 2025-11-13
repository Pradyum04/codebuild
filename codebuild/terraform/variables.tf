variable "region" { default = "ap-south-1" }
variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "azs" { default = ["ap-south-1a", "ap-south-1b"] }
variable "repo_name" { default = "hello-world-app" }
variable "cluster_name" { default = "hello-world-cluster" }
