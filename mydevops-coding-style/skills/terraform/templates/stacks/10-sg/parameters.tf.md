# Template: stacks/10-sg/parameters.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
resource "aws_ssm_parameter" "sg_id" {
  count = length(var.sg_names)
  name  = "/${var.project}/${var.environment}/${var.sg_names[count.index]}_sg_id" # /roboshop/dev/backend_alb_sg_id, /roboshop/dev/mongodb_sg_id
  type  = "String"
  value = module.sg[count.index].sg_id
  overwrite = true
}
```
