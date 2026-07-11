
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*"]
  }
}


resource "aws_launch_template" "web" {
  name_prefix = "web"

  image_id = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  vpc_security_group_ids = [
    var.security_group_id
  ]
    
   user_data = base64encode(<<EOF
#!/bin/bash

yum install -y httpd

systemctl enable httpd
systemctl start httpd

echo "<h1>Hello from ASG</h1>" > /var/www/html/index.html

EOF
)


}



resource "aws_autoscaling_group" "web" {

  name = "web-asg"

  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity

  vpc_zone_identifier = var.private_subnet_ids

  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }
}
