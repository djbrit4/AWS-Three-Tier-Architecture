resource "aws_lb" "web_tier" {
  name               = "web-tier-app-lb"
  internal           = false
  load_balancer_type = "application"
  # using HTTP/S = application LB
  security_groups    = [aws_security_group.web_load_balancer.id]
  subnets            = [for subnet in aws_subnet.public : subnet.id]

  # IMPORTANT
  enable_deletion_protection = false

  tags = {
    Name = "web-tier-app-lb"
  }
}