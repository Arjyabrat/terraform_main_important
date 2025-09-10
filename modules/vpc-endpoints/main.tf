resource "aws_vpc_endpoint" "endpoints" {
  for_each            = { for ep in var.endpoints : ep.service_name => ep }
  vpc_id              = var.vpc_id
  service_name        = each.value.service_name
  vpc_endpoint_type   = each.value.vpc_endpoint_type
  private_dns_enabled = each.value.private_dns_enabled
  subnet_ids          = var.subnet_ids
  security_group_ids  = var.security_group_ids
}
