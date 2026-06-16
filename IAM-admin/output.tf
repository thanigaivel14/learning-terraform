output "account_id" {
  value = data.aws_caller_identity.asw_ID
}
output "password" {
  value = {
    for user,proile in aws_iam_user_login_profile.user :
    user => "password must be rest"
  }
}