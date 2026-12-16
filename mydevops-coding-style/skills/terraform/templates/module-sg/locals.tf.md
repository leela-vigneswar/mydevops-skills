# Template: module-sg/locals.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
locals{
    common_name = "${var.project}-${var.environment}-${var.sg_name}"
    common_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"
        Name = local.common_name
    }
}
```
