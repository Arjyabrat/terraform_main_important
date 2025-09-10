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
