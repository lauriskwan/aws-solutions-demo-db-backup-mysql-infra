resource "aws_security_group" "demo_db_sg" {
  name       = "demo_db_sg"
  vpc_id     = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.demo_db_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
