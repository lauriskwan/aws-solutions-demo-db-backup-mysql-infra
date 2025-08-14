module "db" {
  source = "terraform-aws-modules/rds/aws"

  identifier = "demomysql"

  engine            = "mysql"
  engine_version    = "8.0.42"
  instance_class    = "db.t4g.micro"
  allocated_storage = 10

  manage_master_user_password = false
  db_name                     = "demomysql"
  username                    = "galleryappadmin"
  password                    = var.db_password
  port                        = "3306"

  iam_database_authentication_enabled = false

  vpc_security_group_ids = [aws_security_group.demo_db_sg.id]
  publicly_accessible    = true
  availability_zone      = "ap-southeast-1a"

  create_db_option_group    = false
  create_db_parameter_group = false
  skip_final_snapshot       = true
}
