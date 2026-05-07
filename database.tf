resource "aws_db_instance" "database" {
  identifier = "my-postgres-db"

  db_name           = "mydb"
  allocated_storage = 20
  engine            = "postgres"
  engine_version    = "18.3"
  instance_class    = "db.t3.micro"

  username                    = "demo"
  manage_master_user_password = true

  db_subnet_group_name   = module.vpc.database_subnet_group_name
  vpc_security_group_ids = [aws_security_group.db-sg.id]

  skip_final_snapshot = true
  publicly_accessible = false
}