# Run: tofu test

mock_provider "ns" {
  mock_data "ns_workspace" {
    defaults = {
      block_name = "network"
      block_ref  = "network-abc"
      aws_tags   = { "Stack" = "primary" }
    }
  }
}

mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = { names = ["us-east-1a", "us-east-1b", "us-east-1c"] }
  }
  mock_data "aws_vpc_endpoint_service" {
    defaults = { service_name = "com.amazonaws.us-east-1.s3express" }
  }
}

mock_provider "random" {
  mock_resource "random_string" {
    defaults = { result = "abcde" }
  }
}

run "off_by_default" {
  command = plan

  assert {
    condition     = length(resource.aws_vpc_endpoint.s3express) == 0
    error_message = "the endpoint must be opt-in"
  }
}

run "enabled" {
  variables {
    vpc_endpoints = { s3express = true }
    intra_subnets = ["10.0.201.0/24"]
  }

  override_resource {
    target = module.network.aws_route_table.private
    values = { id = "rtb-private" }
  }

  override_resource {
    target = module.network.aws_route_table.public
    values = { id = "rtb-public" }
  }

  override_resource {
    target = module.network.aws_route_table.intra
    values = { id = "rtb-intra" }
  }

  assert {
    condition     = resource.aws_vpc_endpoint.s3express[0].service_name == "com.amazonaws.us-east-1.s3express" && resource.aws_vpc_endpoint.s3express[0].vpc_endpoint_type == "Gateway"
    error_message = "must be the S3 Express gateway endpoint"
  }

  assert {
    condition     = resource.aws_vpc_endpoint.s3express[0].route_table_ids == toset(["rtb-private", "rtb-public", "rtb-intra"])
    error_message = "private, public and intra route tables must all use the endpoint"
  }
}

run "omitted_service_is_off" {
  command = plan

  variables {
    vpc_endpoints = {}
  }

  assert {
    condition     = length(resource.aws_vpc_endpoint.s3express) == 0
    error_message = "a service left out of vpc_endpoints must stay off"
  }
}
