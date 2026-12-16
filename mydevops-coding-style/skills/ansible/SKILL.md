---
name: ansible
description: Write or fix Ansible playbooks and roles in the JoinDevOps (DAWS 90s) style. Use for configuring servers, roles, templates, inventory, ansible.cfg or group_vars.
---

# Ansible, JoinDevOps style

## Templates (in `templates/`)
A full roles-based project: `roboshop.yaml`, `ansible.cfg`, `inventory.ini`, `group_vars/all/all.yaml`, `roles/`. Start from `roles/common/` and the closest component role (`catalogue` NodeJS, `shipping` Java, `payment` Python, `frontend` nginx, `mongodb`/`mysql`/`redis`/`rabbitmq` backing services). `instance-creation.yaml` creates EC2 and DNS records.

## Layout
One dispatcher playbook (`hosts: "{{ component }}"`, `connection: local`, `become: yes`), one role per component, shared steps in the `common` role called with `import_role` + `tasks_from`.

## Rules
- Files end in `.yaml`, no leading `---`, 2-space indent, list dashes level with their parent key.
- Task names: lowercase, start with a verb.
- Short builtin module names (`copy`, `service`, `package`); full names only for collections (`amazon.aws.*`, `community.*`).
- The generic `package` module rather than a distro-specific one; `yes` for booleans as in the templates.
- Hostnames in `group_vars/all/all.yaml` as `<COMPONENT>_HOST`.
- Role folders only as needed: `tasks templates files vars meta handlers`.
- Secrets come from SSM with the `amazon.aws.aws_ssm` lookup.
- Guard one-time work (schema load) with a check task and `when:`.

## Vendor package repositories
MongoDB and RabbitMQ come from the vendor's own package repository, which the roles do not set up. Do not add repository files or repository tasks; tell the student in one line to enable the vendor repository on the server first, following the vendor's documentation.

## Run
Run `roboshop.yaml` with `component` (for example `mysql`) and `env` (for example `dev`) passed as extra variables. `env` is needed wherever a secret is looked up. Required collections: `amazon.aws`, `community.general`, `community.mysql`, `community.rabbitmq`.

## How to work
Every template is a Markdown file named after the real file plus `.md` (for example `roboshop.yaml.md` holds `roboshop.yaml`). The code is inside the code block. Name the files you write without `.md` and without the code fence.

1. Find the closest file in the `templates/` folder next to this SKILL.md and **read it before writing**. Copy its structure, naming, ordering, indentation and comment voice. Change only what the task needs.
2. Write only what was asked. Do not add features, folders, tools or "best practice" extras the templates do not have. If something is genuinely risky, mention it in one line after the code.
3. If the templates do not cover the task, say so, then follow the conventions below as closely as possible.

## Placeholders and secrets (always)
- `<NAME>` (or `YOUR_NAME` inside shell scripts) marks a value the student must fill in: domain, zone ID, AWS account ID, region, AMI, Git org, state bucket, registry. Never invent a value. After writing code, list the placeholders used.
- Never write a real password, token or key into code. Use a prompt, a placeholder, a `sensitive` variable, SSM Parameter Store or CI secrets, as shown in the templates.
- The class repos hardcode some of these for lab convenience. When you use the safer form, tell the student in one line what differs from class.
