terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.30.0"
    }
  }
}

#resource "null_resource" "upload_website" {
  # Triggers the resource to run again if your index or style files change
#  triggers = {
 #   index_hash  = filemd5("${path.module}/index.html")
  #  style_hash  = filemd5("${path.module}/styles.css")
   # instance_id = aws_instance.nginxserver.id # REPLACE THIS
  #}

  #connection {
   # type        = "ssh"
    #user        = "ec2-user"                          # Use "ubuntu" if using Ubuntu AMI
    #private_key = file("${path.module}/your-key.pem") # Path to your .pem key
    #host        = aws_instance.nginxserver.public_ip  # REPLACE THIS
  #}

  # 1. Upload index.html to /tmp/
  #provisioner "file" {
   # source      = "${path.module}/index.html"
    #destination = "/tmp/index.html"
  #}

  # 2. Upload styles.css to /tmp/
  #provisioner "file" {
   # source      = "${path.module}/styles.css"
    #destination = "/tmp/styles.css"
  #}

  # 3. Move files to Nginx directory and restart service
  #provisioner "remote-exec" {
   # inline = [
    #  "sudo mv /tmp/index.html /var/www/html/index.html",
     # "sudo mv /tmp/styles.css /var/www/html/styles.css",
      #"sudo systemctl restart nginx"
    #]
  #}
#}