########################## Public subnets ##########################


resource "aws_subnet" "public" {
  for_each = var.public_subnet_octets
  vpc_id = aws_vpc.main.id

  cidr_block              = "${var.vpc_cidr_base}.${each.value}.0/24"

  availability_zone = element(
    data.aws_availability_zones.available.names, 
    index(keys(var.public_subnet_octets), each.key)
  )
  map_public_ip_on_launch = true # allow public IPs to be assigned 

  tags = {
    Name = "Public-${element(data.aws_availability_zones.available.names, index(keys(var.public_subnet_octets), each.key))}"
  }
}


########################## Private subnets ##########################

resource "aws_subnet" "private" {
  for_each = var.private_subnet_octets
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "${var.vpc_cidr_base}.${each.value}.0/24"
  availability_zone       = element(
    data.aws_availability_zones.available.names,
    index(keys(var.private_subnet_octets), each.key)
  )
  map_public_ip_on_launch = false

  tags = {
    Name = "private-${element(data.aws_availability_zones.available.names, index(keys(var.private_subnet_octets), each.key))}"
  }
}

