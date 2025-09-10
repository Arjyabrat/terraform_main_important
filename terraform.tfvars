aws_region = "us-east-1"

vpc_cidr = "10.0.0.0/16"
public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]
availability_zones = ["us-east-1a", "us-east-1b"]

sg_rules = [
  {
    name        = "eks-allow"
    description = "Allow worker communication"
    ingress = [
      { from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
    ]
    egress = [
      { from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }
    ]
  }
]

iam_roles = {
  cluster_role = {
    assume_role_policy = <<EOT
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Principal": { "Service": "eks.amazonaws.com" },
    "Action": "sts:AssumeRole"
  }]
}
EOT
  }
  node_role = {
    assume_role_policy = <<EOT
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Principal": { "Service": "ec2.amazonaws.com" },
    "Action": "sts:AssumeRole"
  }]
}
EOT
  }
}

iam_policies = {
  cluster_policy = { role_name = "cluster_role", policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy" }
  node_policy    = { role_name = "node_role", policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy" }
}

vpc_endpoints = [
  { service_name = "com.amazonaws.us-east-1.s3", vpc_endpoint_type = "Gateway", private_dns_enabled = false },
  { service_name = "com.amazonaws.us-east-1.ecr.dkr", vpc_endpoint_type = "Interface", private_dns_enabled = true }
]

cluster_name    = "private-eks-cluster"
cluster_version = "1.28"

node_groups = [
  { name = "worker-group-1", instance_types = ["t3.medium"], desired_size = 2, min_size = 1, max_size = 3 }
]
