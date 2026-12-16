# Template: stacks/10-sg/main.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
module "sg" {
    count = length(var.sg_names)
    source = "git::https://github.com/<GIT_ORG>/terraform-aws-sg.git?ref=main"
    project = var.project
    environment = var.environment
    vpc_id = local.vpc_id
    sg_name = replace(var.sg_names[count.index], "_", "-")
}
```
