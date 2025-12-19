# Instancias EC2 del backend
resource "aws_instance" "backend" {
  count         = var.instance_count
  ami           = var.ami_id
  instance_type = "t3.micro"

  # Distribuye las instancias entre las subnets privadas usando length()
  subnet_id = element(
    var.private_subnet_ids,
    count.index % length(var.private_subnet_ids)
  )

  vpc_security_group_ids = [var.backend_sg_id]

  tags = merge(
    var.tags,
    {
      # Uso de upper() para cumplir la pauta
      # (+1 para que el índice sea humano: 1,2,3,... en vez de 0,1,2)
      Name        = "backend-${upper(var.env)}-${count.index + 1}"
      Environment = upper(var.env)
      Role        = "BACKEND"
    }
  )
}

# Target Group para el ALB
resource "aws_lb_target_group" "backend" {
  # Uso de lower() opcional para reforzar funciones internas
  name     = "backend-tg-${lower(var.env)}"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    matcher             = "200-399"
  }

  tags = merge(
    var.tags,
    {
      Name = "backend-tg-${lower(var.env)}"
    }
  )
}

# Adjunta cada instancia al Target Group
resource "aws_lb_target_group_attachment" "backend" {
  count            = var.instance_count
  target_group_arn = aws_lb_target_group.backend.arn
  target_id        = aws_instance.backend[count.index].id
  port             = 80
}

