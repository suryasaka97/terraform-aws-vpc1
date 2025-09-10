data "aws_availability_zones" "available" {
  state = "available"
}

#default - (Optional) Boolean constraint on whether the desired VPC is the default VPC for the region.

data "aws_vpc" "default" {
  default = true
}

/* output "azs_info" {
    value = data.aws_availability_zones.available
} */


data "aws_route_table" "default" {
vpc_id = data.aws_vpc.default.id
  filter {
    name   = "association.main"
    values = ["true"]
  }
}