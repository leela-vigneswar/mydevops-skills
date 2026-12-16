module "vpc" {
    source = "git::https://github.com/<GIT_ORG>/terraform-aws-vpc.git?ref=main"
    project = var.project
    environment = var.environment
    is_peering_required = false
}
