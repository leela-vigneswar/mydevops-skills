variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "app_version" {
    default = "v3"
}

variable "component" {
    type = string
}

variable "domain_name" {
    default = "<DOMAIN_NAME>"
}

variable "rule_priority" {
    #type = string
}

variable "ssh_password" {
    type = string
    sensitive = true
}
