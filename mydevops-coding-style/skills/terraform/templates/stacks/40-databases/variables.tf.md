# Template: stacks/40-databases/variables.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "zone_id" {
    default = "<ZONE_ID>"
}  

variable "domain_name" {
    default = "<DOMAIN_NAME>"
}

variable "mysql_root_password" {
    type = string
    sensitive = true
}

variable "ssh_password" {
    type = string
    sensitive = true
}
```
