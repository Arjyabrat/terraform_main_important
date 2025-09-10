resource "aws_iam_role" "roles" {
  for_each = var.iam_roles
  name     = each.key
  assume_role_policy = each.value.assume_role_policy
}

resource "aws_iam_role_policy_attachment" "attachments" {
  for_each   = var.iam_policies
  role       = each.value.role_name
  policy_arn = each.value.policy_arn
}
