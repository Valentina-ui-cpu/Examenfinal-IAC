locals {
  # Si no hay IPs permitidas, la lista efectiva queda vacía
  # => no se crean reglas de ingreso => deniega todo acceso externo
  effective_allowed_ips = length(var.allowed_ips) == 0 ? [] : var.allowed_ips
}

# SG para el ALB (entrada desde internet / allowed_ips)
resource "aws_security_group" "alb" {
  name        = "alb-sg"
  description = "Security Group para el ALB"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.tags,
    { Name = "alb-sg" }
  )
}

# Reglas de ingreso al ALB basadas en allowed_ips (usa for_each)
resource "aws_security_group_rule" "alb_ingress_http" {
  for_each = toset(local.effective_allowed_ips)

  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = [each.key]
  security_group_id = aws_security_group.alb.id
}

# SG para el backend (solo recibe desde el ALB)
resource "aws_security_group" "backend" {
  name        = "backend-sg"
  description = "Security Group para instancias backend"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.tags,
    { Name = "backend-sg" }
  )
}

# SG para la base de datos (solo recibe desde el backend)
resource "aws_security_group" "database" {
  name        = "database-sg"
  description = "Security Group para la base de datos"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = "tcp"
    security_groups = [aws_security_group.backend.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.tags,
    { Name = "database-sg" }
  )
}

