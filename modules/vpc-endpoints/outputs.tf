output "endpoint_ids" {
  value = [for ep in aws_vpc_endpoint.endpoints : ep.id]
}
