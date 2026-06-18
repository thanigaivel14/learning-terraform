terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
        
    }
  }
}

//i am role creation

resource "aws_iam_role" "iam_role" {
  name = "lamda_role"
   assume_role_policy = jsonencode(
    {
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Effect": "Allow",
      "Sid": ""
    }
  ]
}
   )
}
//policy creation
resource "aws_iam_policy" "policy" {
  name        = "test_policy"
  path        = "/"
  description = "My test policy"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "Statement1",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "*"
    }
  ]
})
}

resource "aws_iam_policy_attachment" "attach_iam_policy_to_iam_role" {
    name = "policy_attachment"
  roles = [aws_iam_role.iam_role.name]
  policy_arn = aws_iam_policy.policy.arn
}
 resource "aws_lambda_function" "lamda_func" {
   filename = "${path.module}/hello-python.zip"
   function_name = "first-lamda-func"
   role = aws_iam_role.iam_role.arn
   handler = "hello.lambda_handler"
   runtime = "python3.8"
   depends_on = [ aws_iam_policy_attachment.attach_iam_policy_to_iam_role ]
 }
