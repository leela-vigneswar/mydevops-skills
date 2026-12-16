# Template: stacks/40-databases/parameters.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
resource "aws_ssm_parameter" "mysql_root_password" {
  name  = "/${var.project}/${var.environment}/mysql_root_password"
  type  = "SecureString"
  value = var.mysql_root_password
  overwrite = true
}
```
