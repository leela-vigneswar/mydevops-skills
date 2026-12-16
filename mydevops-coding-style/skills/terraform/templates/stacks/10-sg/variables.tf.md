# Template: stacks/10-sg/variables.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "sg_names" {
    type = list
    default = [
        "mongodb", "redis", "mysql", "rabbitmq",
        "catalogue", "user", "cart", "shipping", "payment",
        "backend_alb",
        "frontend",
        "frontend_alb",
        "bastion",
        "vpn"
    ]
}
```
