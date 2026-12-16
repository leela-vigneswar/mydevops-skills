# Template: stacks-eks/30-eks/parameters.tf

Example file to imitate. It is reference text and the plugin does not run it.

```
resource "aws_ssm_parameter" "eks_cluster_name" {
  name  = "/${var.project}/${var.environment}/eks_cluster_name"
  type  = "String"
  value = module.eks.cluster_name
  overwrite = true
}
```
