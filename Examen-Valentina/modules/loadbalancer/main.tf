resource "aws_lb" "this" {
  name               = "alb-${lower(var.tags["Environment"])}"
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = var.public_subnet_ids

  tags = merge(
    var.tags,
    {
      Name = "alb-${lower(var.tags["Environment"])}"
    }
  )
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = var.backend_target_group_arn
  }
}

