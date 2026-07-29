variable "db_user" {
  type = string
}
variable "db_password" {
  type= string
}
variable "instance_cl" {
  type = string
}
variable "storage" {
  type = number
}
variable "engine_v" {
  type = string
}
variable "private_subnet_ids" {
  description = "List of private subnet IDs for DB subnet group"
  type        = list(string)
}
variable "db_security_group_id" {
  description = "Security group ID for the database"
  type        = string
}
