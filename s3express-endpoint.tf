data "aws_vpc_endpoint_service" "s3express" {
  service      = "s3express"
  service_type = "Gateway"

  count = var.enable_s3express_endpoint ? 1 : 0
}

// S3 Express does not use the standard S3 gateway endpoint.
resource "aws_vpc_endpoint" "s3express" {
  vpc_id            = module.network.vpc_id
  service_name      = data.aws_vpc_endpoint_service.s3express[0].service_name
  vpc_endpoint_type = "Gateway"
  tags              = local.tags

  route_table_ids = concat(
    module.network.private_route_table_ids,
    module.network.public_route_table_ids,
    module.network.intra_route_table_ids,
  )

  count = var.enable_s3express_endpoint ? 1 : 0
}
