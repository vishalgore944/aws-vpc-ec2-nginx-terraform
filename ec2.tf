# EC2 instance for Nginx server
resource "aws_instance" "nginxserver" {
  ami                         = "ami-0532be01f26a3de55"
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public-subnet.id
  vpc_security_group_ids      = [aws_security_group.nginx-sg.id]
  associate_public_ip_address = true

# This script runs once when the server is created.
# It installs Nginx and writes your local HTML/CSS files to the server.

  user_data = <<-EOF
              #!/bin/bash

              # 1. Install Nginx (Adjust if using Ubuntu)
              sudo yum update -y
              sudo yum install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx

              # 3. Write index.html to the CORRECT Nginx folder
              # (Amazon Linux uses /usr/share/nginx/html, not /var/www/html)
              cat << 'HTML' > /usr/share/nginx/html/index.html
              ${file("${path.module}/index.html")}
              HTML

              # 4. Write styles.css
              cat << 'CSS' > /usr/share/nginx/html/styles.css
              ${file("${path.module}/styles.css")}
              CSS
              
              # 5. Restart Nginx to ensure changes are picked up
              systemctl restart nginx
            EOF

  tags = {
    Name = "Nginxserver"
  }
}