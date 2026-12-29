provider "aws" {
  default_tags {
    tags = local.tags
  }

  ignore_tags {
    key_prefixes = ["kubernetes.io/"]
  }
}
data "aws_availability_zones" "this" {}
