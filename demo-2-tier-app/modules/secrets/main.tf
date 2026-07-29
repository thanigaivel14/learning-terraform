resource "random_password" "db_password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}
resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_secretsmanager_secret" "db_password" {
  name = "db_password-${random_id.suffix.id}"
  description = "database password"
}


resource "aws_secretsmanager_secret_version" "db_password" {
    secret_id = aws_secretsmanager_secret.db_password.id
    secret_string = jsonencode({
        username = "user1"
        password = random_password.db_password.result
        engine = "mysql"
        host = ""
    })
}