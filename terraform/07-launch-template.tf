resource "aws_launch_template" "web_tier" {
  name = "web-app-template"
  description = "launch template for the web tier's apps"
  image_id = data.aws_ssm_parameter.al2023.value
  instance_type = "t2.micro"
  key_name = "my-ec2-key"
  vpc_security_group_ids = [aws_security_group.web_tier.id]
  
# Only use this when Hardcoding specific Private IP addresses, \
# or creating multiple network interfaces. \
# If used, then do not use the vpc_security_group_ids line simultaneously.  
#   network_interfaces {
#     security_groups = [ aws_security_group.web_tier.id ]
#   }

  user_data = filebase64("./scripts/user_data.sh")

  tag_specifications {
    resource_type = "instance"
    tags = {
      ManagedBy = "terraform"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

