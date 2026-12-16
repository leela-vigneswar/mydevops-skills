# Template: stacks/90-components/variables.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
variable "environment" {
    default = "dev"
}

variable "zone_id" {
    default = "<ZONE_ID>"
}  

variable "domain_name" {
    default = "<DOMAIN_NAME>"
}

variable "components" {
    default = {
        catalogue = {
            rule_priority = 10
            app_version = "v3"
        }
        user = {
            rule_priority = 20
            app_version = "v3"
        }
        cart = {
            rule_priority = 30
            app_version = "v3"
        }
        shipping = {
            rule_priority = 40
            app_version = "v3"
        }
        payment = {
            rule_priority = 50
            app_version = "v3"
        }
        frontend = {
            rule_priority = 10
            app_version = "v3"
        }
    }
}

variable "ssh_password" {
    type = string
    sensitive = true
}
```
