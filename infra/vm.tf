resource "aws_instance" "vm" {
  ami                         = var.instance_ami
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.subnet.id
  vpc_security_group_ids      = [aws_security_group.security_group.id]
  associate_public_ip_address = true

  user_data = <<-EOF
            #!/bin/bash
            apt update -y
            apt upgrade -y

            apt install -y \
                git \
                ca-certificates \
                curl \
                gnupg \
                lsb-release \
                software-properties-common

            mkdir -p /etc/apt/keyrings
            curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg

            echo \
            "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
            https://download.docker.com/linux/ubuntu \
            $(lsb_release -cs) stable" | \
            tee /etc/apt/sources.list.d/docker.list > /dev/null

            apt update -y

            apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

            systemctl enable docker
            systemctl start docker

            usermod -aG docker $USER

            mkdir -p /app
            cd /app && git clone "${var.project_repository}"
            cd /app/"${var.project_name}" && docker compose up -d --build

            EOF
}