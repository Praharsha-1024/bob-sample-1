# VPC Outputs

output "vpc_id" {
  description = "ID of the VPC"
  value       = ibm_is_vpc.sample_vpc.id
}

output "vpc_name" {
  description = "Name of the VPC"
  value       = ibm_is_vpc.sample_vpc.name
}

output "vpc_crn" {
  description = "CRN of the VPC"
  value       = ibm_is_vpc.sample_vpc.crn
}

output "subnet_id" {
  description = "ID of the subnet"
  value       = ibm_is_subnet.sample_subnet.id
}

output "subnet_name" {
  description = "Name of the subnet"
  value       = ibm_is_subnet.sample_subnet.name
}

output "subnet_ipv4_cidr_block" {
  description = "IPv4 CIDR block of the subnet"
  value       = ibm_is_subnet.sample_subnet.ipv4_cidr_block
}
