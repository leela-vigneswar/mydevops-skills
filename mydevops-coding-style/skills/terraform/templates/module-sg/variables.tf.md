# Template: module-sg/variables.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
variable "project" {
    type = string
}

variable "environment" {
    type = string
}

variable "sg_name" {
    type = string
}

variable "vpc_id" {
    type = string
}

variable "sg_tags" {
    type = map
    default = {}
}
```
