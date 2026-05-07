# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lb

resource "aws_lb" "app_load_balancer" {
  name               = "app-load-balancer"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb-sg.id]

  subnets            = module.vpc.public_subnets  # return เป็น list ของ subnets id อยู่แล้ว
  # subnets            = [for subnet in module.vpc.public_subnets : subnet]

  enable_deletion_protection = false

  #   access_logs {
  #     bucket  = aws_s3_bucket.lb_logs.id
  #     prefix  = "test-lb"
  #     enabled = true
  #   }

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}

# ALB Listener
resource "aws_lb_listener" "app_load_balancer" {
  load_balancer_arn = aws_lb.app_load_balancer.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.ec2_tg.arn
  }
}

# Target Group
# https://registry.terraform.io/providers/-/aws/6.8.0/docs/resources/lb_target_group

resource "aws_lb_target_group" "ec2_tg" {
  name        = "alb-ec2-target-group"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = module.vpc.vpc_id
  target_type = "instance"
}

# Target Groups Attachment
# https://registry.terraform.io/providers/-/aws/latest/docs/resources/lb_target_group_attachment

resource "aws_lb_target_group_attachment" "ec2_tg_attach" {
  count = length(aws_instance.ec2_instance)

  target_group_arn = aws_lb_target_group.ec2_tg.arn
  target_id        = aws_instance.ec2_instance[count.index].id
  port             = 80
}

# TODO: Add health check