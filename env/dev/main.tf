module "src" {
  source = "../../src"

  vpc_id = var.vpc_id
  db_password = var.db_password
}