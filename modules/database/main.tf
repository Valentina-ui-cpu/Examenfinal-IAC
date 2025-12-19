
# Subnet group para la BD
# (Mejora: usar subnets privadas)

resource "aws_db_subnet_group" "this" {
  name       = "eva3-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = merge(
    var.tags,
    {
      Name = "eva3-db-subnet-group"
    }
  )
}


# RDS Instance

resource "aws_db_instance" "this" {
  identifier = "eva3-db-${lower(var.db_engine)}"

  allocated_storage = 20
  engine            = lower(var.db_engine)
  instance_class    = "db.t3.micro"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.database_sg_id]

  # Mejora: NO exponer la BD públicamente
  publicly_accessible = false

  # Buenas prácticas (seguras para evaluación)
  storage_encrypted     = true
  multi_az              = false
  deletion_protection   = false
  skip_final_snapshot   = true
  apply_immediately     = true

  tags = merge(
    var.tags,
    {
      Name   = "eva3-db"
      Engine = upper(var.db_engine)
    }
  )
}

