locals {
  name_prefix = "${var.service_name}-${var.environment}"

  common_tags = merge(
    var.tags,
    {
      Project     = var.service_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Component   = "network"
    }
  )

  vpc_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-vpc"
      Role = "network-boundary"
    }
  )

  internet_gateway_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-igw"
      Role = "internet-access"
    }
  )

  public_subnet_tags = merge(
    local.common_tags,
    {
      Name         = "${local.name_prefix}-public-subnet"
      Tier         = "public"
      Reachability = "internet-gateway"
    }
  )

  private_subnet_tags = merge(
    local.common_tags,
    {
      Name         = "${local.name_prefix}-private-subnet"
      Tier         = "private"
      Reachability = "isolated"
    }
  )

  public_route_table_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-public-rt"
      Tier = "public"
    }
  )

  application_security_group_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-application-sg"
      Role = "application-access-control"
    }
  )
}