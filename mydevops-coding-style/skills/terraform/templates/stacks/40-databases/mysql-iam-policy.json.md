# Template: stacks/40-databases/mysql-iam-policy.json

Example file to imitate. It is reference text and the plugin does not run it.

```
{
	"Statement": [
		{
			"Action": "ssm:GetParameter",
			"Effect": "Allow",
			"Resource": "arn:aws:ssm:<AWS_REGION>:<AWS_ACCOUNT_ID>:parameter/roboshop/dev/mysql_root_password",
			"Sid": "VisualEditor0"
		},
		{
			"Action": "ssm:DescribeParameters",
			"Effect": "Allow",
			"Resource": "*",
			"Sid": "VisualEditor1"
		}
	],
	"Version": "2012-10-17"
}
```
