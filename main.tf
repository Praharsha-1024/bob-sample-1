# IBM Cloud VPC Infrastructure Configuration
# Simple VPC with one subnet - no instances

terraform {
  required_version = ">= 1.9.0"
}

##############################################################################
# Data Sources
##############################################################################

# Resource Group
data "ibm_resource_group" "resource_group" {
  name = var.resource_group_name
}

##############################################################################
# VPC
##############################################################################

resource "ibm_is_vpc" "sample_vpc" {
  name                        = "${var.prefix}-vpc"
  resource_group              = data.ibm_resource_group.resource_group.id
  address_prefix_management   = "auto"
  default_network_acl_name    = "${var.prefix}-vpc-default-acl"
  default_security_group_name = "${var.prefix}-vpc-default-sg"
  default_routing_table_name  = "${var.prefix}-vpc-default-rt"
  tags                        = var.tags
}

##############################################################################
# Subnet
##############################################################################

resource "ibm_is_subnet" "sample_subnet" {
  name                     = "${var.prefix}-subnet"
  vpc                      = ibm_is_vpc.sample_vpc.id
  zone                     = "${var.region}-1"
  total_ipv4_address_count = 256
  resource_group           = data.ibm_resource_group.resource_group.id
}
