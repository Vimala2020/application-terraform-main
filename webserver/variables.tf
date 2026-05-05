variable "rds_db_username" {
	description = "This will be passed from jenkins pipeline"
}

variable "rds_db_userpwd" {
	description = "This will be passed from jenkins pipeline"
}

variable "gitlab_access_token" {
	description = "This will be passed from jenkins pipeline"
}

variable "aws_access_key" {
	description = "This will be passed from jenkins pipeline"
}

variable "aws_secret_key" {
	description = "This will be passed from jenkins pipeline"
}

variable "bucket_name" {
	type        = string
	default     = "mallayya-demo-bucket"
}

/* 
variable "rds_endpoint" {
	type        = string
	default     = "employee-database.c6tn0zl1rvju.us-east-1.rds.amazonaws.com" # NEED TO if can be read by data block
}

variable "gitlab_pwd" {
	description = "This will be passed from jenkins pipeline"
}
*/