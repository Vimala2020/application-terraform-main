resource "aws_db_instance" "database" {
    allocated_storage    = 20
    identifier           = "bits-proj-rds"
    storage_type         = "gp2"
    engine               = "mysql"
    engine_version       = "8.0.27"
    instance_class       = "db.t2.micro"
    name                 = "BitsProjectRDS"
    username             = var.rds_db_username
    password             = var.rds_db_userpwd
    publicly_accessible  = "true"
    skip_final_snapshot  = "true"
    tags = {
    Name = "BitsProjectRDS"
  }
}