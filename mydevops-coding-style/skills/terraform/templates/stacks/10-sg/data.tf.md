# Template: stacks/10-sg/data.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.environment}/vpc_id"
}
```
