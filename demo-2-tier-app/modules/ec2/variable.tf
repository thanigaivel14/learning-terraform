variable "public_sn" {
 type = string 
}
variable "sg" {
  type = string
}
variable "db_host" {
  type = string
}
variable "db_username" {
  description = "Database username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Database name"
  type        = string
}