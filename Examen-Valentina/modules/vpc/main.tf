data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  private_subnet_offset = 100

  # Convertimos maps a listas de keys ordenadas para asignar AZ por índice
  public_keys  = sort(keys(var.public_subnets))
  private_keys = sort(keys(var.private_subnets))
}

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = merge(var.tags, { Name = var.vpc_name })
}

resource "aws_subnet" "public" {
  for_each = var.public_subnets

  vpc_id                  = aws_vpc.main.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, each.value)
  map_public_ip_on_launch = true

  # AZ distinta según posición del nombre de subnet
  availability_zone = data.aws_availability_zones.available.names[
    index(local.public_keys, each.key) % length(data.aws_availability_zones.available.names)
  ]

  tags = merge(var.tags, {
    Name = "${each.key}-public"
    Tier = "public"
  })
}

resource "aws_subnet" "private" {
  for_each = var.private_subnets

  vpc_id     = aws_vpc.main.id
  cidr_block = cidrsubnet(var.vpc_cidr, 8, each.value + local.private_subnet_offset)

  availability_zone = data.aws_availability_zones.available.names[
    index(local.private_keys, each.key) % length(data.aws_availability_zones.available.names)
  ]

  tags = merge(var.tags, {
    Name = "${each.key}-private"
    Tier = "private"
  })
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
  tags   = merge(var.tags, { Name = "${var.vpc_name}-igw" })
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = merge(var.tags, { Name = "${var.vpc_name}-public-rt" })
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  route_table_id = aws_route_table.public.id
  subnet_id      = each.value.id
}

