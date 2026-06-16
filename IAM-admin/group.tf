resource "aws_iam_group" "edc" {
  name = "Education"
  path = "/groups"
}
resource "aws_iam_group" "sl" {
  name = "Sales"
  path = "/groups"
}

resource "aws_iam_group" "rep" {
  name = "Reception"
  path = "/groups"
}
resource "aws_iam_group_membership" "education_members" {

  name  = "education-members"

  group = aws_iam_group.edc.name

  users = [
    for user in values(aws_iam_user.users) :
    user.name
    if user.tags.department == "Education"
  ]
}

resource "aws_iam_group_membership" "sales_members" {

  name  = "sales-members"

  group = aws_iam_group.sl.name

  users = [
    for user in values(aws_iam_user.users) :
    user.name
    if user.tags.department == "Sales"
  ]
}
resource "aws_iam_group_membership" "reception_members" {

  name  = "reception-members"

  group = aws_iam_group.rep.name

  users = [
    for user in values(aws_iam_user.users) :
    user.name
    if user.tags.department == "Reception"
  ]
}