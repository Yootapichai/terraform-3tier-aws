output "alb_dns" {
  value       = aws_lb.app_load_balancer.dns_name
  description = "Load Balancer DNS Name"
}

