resource "aws_launch_template" "web" {

  name_prefix   = "web-template"

  image_id      = "ami-0bc151a94289adb52"

  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = base64encode(<<EOF
#!/bin/bash
yum update -y
yum install httpd -y
systemctl start httpd
systemctl enable httpd

echo "<h1>Production Web Application</h1>" > /var/www/html/index.html
EOF
)
}
