########################## Public rtb ##########################
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  # default gateway route 
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "terraform-public-rtb"
  }
}

resource "aws_route_table_association" "public" {
  for_each = var.public_subnet_octets

subnet_id      = aws_subnet.public[each.key].id

route_table_id = aws_route_table.public.id
}

########################## Private rtb ##########################
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  # default gateway route 
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = {
    Name = "terraform-private-rtb"
  }
}

resource "aws_route_table_association" "private" {
  for_each = var.private_subnet_octets

  subnet_id      = aws_subnet.private[each.key].id

  route_table_id = aws_route_table.private.id
}