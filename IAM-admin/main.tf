resource "aws_iam_user" "users" {
    for_each = {for user in local.users: user.first_name => user}
    name     = each.key
    path = "/users/"
    tags = {
        "display_name" = each.value.first_name
        "department"   = each.value.department
        "job_title"     = each.value.job_title
    }   
}

resource "aws_iam_user_login_profile" "user" {
  for_each = aws_iam_user.users
    user    = each.value.name

    password_reset_required = true
    

}
