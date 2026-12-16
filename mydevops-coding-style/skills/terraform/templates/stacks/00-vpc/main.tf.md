# Template: stacks/00-vpc/main.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
module "vpc" {
    source = "git::https://github.com/<GIT_ORG>/terraform-aws-vpc.git?ref=main"
    project = var.project
    environment = var.environment
    is_peering_required = false
}
```
