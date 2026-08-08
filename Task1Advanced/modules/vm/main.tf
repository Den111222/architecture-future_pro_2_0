# Создание ключевой пары
resource "aws_key_pair" "vm" {
  key_name   = "${var.vm_name}-key"
  public_key = file(var.public_ssh_key_path)
}

# Создание security group
resource "aws_security_group" "vm" {
  name        = "${var.vm_name}-sg"
  description = "Allow SSH and HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.vm_name}-sg"
    Environment = var.environment
  }
}

# Создание EC2 инстанса
resource "aws_instance" "vm" {
  ami                         = var.image_id
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.vm.key_name
  vpc_security_group_ids      = [aws_security_group.vm.id]
  subnet_id                   = var.subnet_id
  availability_zone           = var.zone
  associate_public_ip_address = true

  user_data = var.user_data

  tags = {
    Name        = var.vm_name
    Environment = var.environment
  }
}

# Создание дополнительного диска (EBS)
resource "aws_ebs_volume" "additional" {
  count = var.additional_disk_size > 0 ? 1 : 0

  availability_zone = var.zone
  size              = var.additional_disk_size
  type              = "gp2"

  tags = {
    Name        = "${var.vm_name}-additional-disk"
    Environment = var.environment
  }
}

# Подключение дополнительного диска
resource "aws_volume_attachment" "additional_attach" {
  count = var.additional_disk_size > 0 ? 1 : 0

  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.additional[0].id
  instance_id = aws_instance.vm.id
}