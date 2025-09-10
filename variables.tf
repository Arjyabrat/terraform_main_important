variable "aws_region" { type = string }

variable "vpc_cidr" { type = string }
variable "public_subnets" { type = list(string) }
variable "private_subnets" { type = list(string) }
variable "availability_zones" { type = list(string) }

variable "sg_rules" {
  type = list(object({
    name        = string
    description = string
    ingress     = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
    egress = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))
}

variable "iam_roles" {
  type = map(object({
    assume_role_policy = string
  }))
}

variable "iam_policies" {
  type = map(object({
    role_name  = string
    policy_arn = string
  }))
}

variable "vpc_endpoints" {
  type = list(object({
    service_name        = string
    vpc_endpoint_type   = string
    private_dns_enabled = bool
  }))
}

variable "cluster_name" { type = string }
variable "cluster_version" { type = string }

variable "node_groups" {
  type = list(object({
    name           = string
    instance_types = list(string)
    desired_size   = number
    min_size       = number
    max_size       = number
  }))
}
