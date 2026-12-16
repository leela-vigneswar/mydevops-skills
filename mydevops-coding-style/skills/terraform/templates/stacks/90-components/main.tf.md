# Template: stacks/90-components/main.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
module "components" {
    for_each = var.components
    source = "git::https://github.com/<GIT_ORG>/terraform-roboshop-component.git?ref=main"
    environment = var.environment
    component = each.key
    app_version = each.value.app_version
    rule_priority = each.value.rule_priority
    ssh_password = var.ssh_password
}
```
