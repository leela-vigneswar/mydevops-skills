# Template: stacks-eks/30-eks/variables.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "eks_version" {
    default = "1.36"
}

variable "enable_blue" {
    default = true
}

variable "blue_version" {
    default = "1.36"
}

variable "enable_green" {
    default = false
}

variable "green_version" {
    default = "1.35"
}
```
