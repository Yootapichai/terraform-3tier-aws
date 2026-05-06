# Load Balancer Security Groups
resource "aws_security_group" "alb-sg" {
  name   = "load-balancer-sg"
  vpc_id = module.vpc.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "alb_allow_http" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "alb_allow_https" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "alb_allow_http_to_web" {
  security_group_id            = aws_security_group.alb-sg.id
  referenced_security_group_id = aws_security_group.app-sg.id
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}


# ---


#  App Tier Security Groups
resource "aws_security_group" "app-sg" {
  name   = "app-sg"
  vpc_id = module.vpc.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "app_allow_http_from_alb" {
  security_group_id = aws_security_group.app-sg.id

  referenced_security_group_id = aws_security_group.alb-sg.id
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
}

resource "aws_vpc_security_group_egress_rule" "app_allow_http_to_db" {
  security_group_id            = aws_security_group.app-sg.id
  referenced_security_group_id = aws_security_group.db-sg.id
  from_port                    = 5432
  ip_protocol                  = "tcp"
  to_port                      = 5432
}

# ---

# Database Tier Security Groups
resource "aws_security_group" "db-sg" {
  name   = "db-sg"
  vpc_id = module.vpc.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "db_allow_tcp_from_app" {
  security_group_id = aws_security_group.db-sg.id

  referenced_security_group_id = aws_security_group.app-sg.id
  ip_protocol                  = "tcp"
  # Postgres Port = 5432
  from_port = 5432
  to_port   = 5432
}

# ---