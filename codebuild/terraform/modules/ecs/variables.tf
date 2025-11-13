variable "cluster_name" {}
variable "ecr_url" {}
variable "subnets" { type = list(string) }
variable "security_group" {}
variable "execution_role_arn" {}
