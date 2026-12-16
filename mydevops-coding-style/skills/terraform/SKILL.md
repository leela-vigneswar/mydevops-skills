---
name: terraform
description: Write or fix Terraform in the JoinDevOps (DAWS 90s) style. Use for any .tf file, AWS VPC, security groups, EC2, ALB, autoscaling, databases, EKS, reusable modules or remote state.
---

# Terraform, JoinDevOps style

## Templates (in `templates/`)
| Task | Read |
|---|---|
| Reusable module: VPC / security group / app component | `module-vpc/`, `module-sg/`, `module-component/` |
| Layered environment on EC2 | `stacks/00-vpc`, `10-sg`, `20-sg-rules`, `30-bastion`, `40-databases`, `90-components` |
| EKS cluster | `stacks-eks/30-eks` |

Read every file of the folder you imitate, not only `main.tf`.

## Bastion user data
The bastion template only grows the disk. Do not add package repositories or tool installs to user data; tell the student in one line to install the tools they need on the bastion themselves.

## Layout
- One repo per reusable module, flat: `main.tf variables.tf locals.tf data.tf outputs.tf`.
- Environment repo: numbered stack folders applied in order, each with its own state.
- Stack files: `provider.tf variables.tf data.tf locals.tf main.tf parameters.tf outputs.tf`, plus `iam.tf`, `r53.tf` when needed. Create only the files that have content.

## Rules
- `provider.tf`: AWS provider pinned to an exact version (copy the template's), S3 backend with `encrypt = true` and `use_lockfile = true`, key `<project>-<stack>.tfstate`.
- Stacks share values through SSM, not `terraform_remote_state`: write `/<project>/<environment>/<key>` in `parameters.tf` (lists joined with commas, `overwrite = true`), read in `data.tf`, unpack in `locals.tf`.
- Own modules: `git::https://github.com/<org>/<repo>.git?ref=main`.
- `common_name` is the project and environment joined with a hyphen; `common_tags` = Project, Environment, `Terraform = "true"`.
- Tags: in stacks `merge({ Name = ... }, local.common_tags)`; in modules `merge(var.<x>_tags, local.common_tags, { Name = ... })`.
- Single resources inside a module are labelled `main`.
- Security rules: one `aws_security_group_rule` per source/destination pair, labelled `<destination>_<source>`, with a short comment.
- Defaults: `project = "roboshop"`, `environment = "dev"`.
- Comments are short and plain, often a trailing example value (`# roboshop-dev`). Keep the template indentation; do not reformat existing files.

## Secrets
Passwords are `sensitive = true` variables with no default, supplied with `TF_VAR_<name>`. Never commit `*.tfvars` holding secrets, saved plan files or state. Keep `.gitignore` covering `.terraform/`, `*.tfstate*`, `*.tfvars`.

## Do not copy
- World-open SSH, or `AdministratorAccess` on a role: use `<MY_PUBLIC_IP>/32` and a narrower policy.
- `cidr_block` in `aws_security_group_rule`: the argument is `cidr_blocks`.
- A module call that depends on module defaults for `project` or `domain_name` when the stack uses other values: pass them in.

## How to work
Every template is a Markdown file named after the real file plus `.md` (for example `main.tf.md` holds `main.tf`). The code is inside the code block. Name the files you write without `.md` and without the code fence.

1. Find the closest file in the `templates/` folder next to this SKILL.md and **read it before writing**. Copy its structure, naming, ordering, indentation and comment voice. Change only what the task needs.
2. Write only what was asked. Do not add features, folders, tools or "best practice" extras the templates do not have. If something is genuinely risky, mention it in one line after the code.
3. If the templates do not cover the task, say so, then follow the conventions below as closely as possible.

## Placeholders and secrets (always)
- `<NAME>` (or `YOUR_NAME` inside shell scripts) marks a value the student must fill in: domain, zone ID, AWS account ID, region, AMI, Git org, state bucket, registry. Never invent a value. After writing code, list the placeholders used.
- Never write a real password, token or key into code. Use a prompt, a placeholder, a `sensitive` variable, SSM Parameter Store or CI secrets, as shown in the templates.
- The class repos hardcode some of these for lab convenience. When you use the safer form, tell the student in one line what differs from class.
