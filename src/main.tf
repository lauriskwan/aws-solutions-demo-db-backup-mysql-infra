module "db" {
  source = "./modules/rds"

  vpc_id = var.vpc_id
  db_password = var.db_password
}

module "s3" {
  source = "./modules/s3"

  bucket_name = "gallery-app-demo-bucket-2utyihbak"
}

module "db_snapshot_bucket" {
  source = "./modules/s3"

  bucket_name = "gallery-app-demo-rds-backup-bucket-2utyihbak"
}