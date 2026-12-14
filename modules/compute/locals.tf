locals {
  instance_name = "${var.service_name}-${var.environment}-instance"

  common_tags = merge(
    var.tags,
    {
      Name        = local.instance_name
      Service     = var.service_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Module      = "compute"
      Component   = "notification-service"
    }
  )

  root_volume_tags = merge(
    local.common_tags,
    {
      Name      = "${local.instance_name}-root-volume"
      Component = "root-volume"
      Encrypted = "true"
    }
  )
}