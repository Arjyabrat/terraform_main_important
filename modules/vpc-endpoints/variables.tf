variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "security_group_ids" { type = list(string) }
variable "endpoints" {
  type = list(object({
    service_name        = string
    vpc_endpoint_type   = string
    private_dns_enabled = bool
  }))
}
