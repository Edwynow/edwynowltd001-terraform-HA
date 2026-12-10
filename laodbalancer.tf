# 2. Application Load Balancer
resource "aws_lb" "edwynowltd_app_lb" {
  name               = "edwynowltd-app-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.edwynow_ha_sg.id]
  # Must specify at least two subnets in different Availability Zones
  subnets            = var.subnet_ids

  tags = {
    Environment = "dev"
  }
}

# 3. Target Group (Routes traffic to EC2 instances on port 80)
resource "aws_lb_target_group" "edwynowltd_app_tg" {
  name        = "edwynowltd-app-tg"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "instance" # Options: instance, ip, lambda, alb

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

# 4. Listener (Connects the ALB to the Target Group)
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.edwynowltd_app_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.edwynowltd_app_tg.arn
  }
}

#create listener on port 443 with forward action
resource "aws_lb_listener" "edwynowltd_app_listener" {
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.edwynowltd_app_tg.arn
  }
  load_balancer_arn = aws_lb.edwynowltd_app_lb.arn
  port              = 443
  protocol          = "HTTPS"
  certificate_arn = aws_acm_certificate.edwynowltd_app_acm_cert.arn
}