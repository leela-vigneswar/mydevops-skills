---
name: docker
description: Write or fix Dockerfiles and docker-compose files in the JoinDevOps (DAWS 90s) style. Use for containerising an app or running a multi-service stack locally.
---

# Docker, JoinDevOps style

## Templates (in `templates/`)
`<component>/Dockerfile` (NodeJS: `catalogue`, `user`, `cart`; Java: `shipping`; Python: `payment`; nginx: `frontend`; data: `mongodb`, `mysql`) and `docker-compose.yaml`.

## Layout
One folder per service holding its Dockerfile and files; one `docker-compose.yaml` at the root.

## Rules
- Two stages with a pinned alpine or slim tag, as in the template for that language; build stage `AS builder`.
- `WORKDIR /app`, `EXPOSE`, create `roboshop` group and user, `chown`, `COPY --from=builder`, `USER roboshop`, exec-form `CMD`.
- Comments are short and explain the line below.
- Compose: top-level `name:`, no `version:` key, each service with `build`, `image`, `container_name`, `ports`, `environment`, `depends_on`; one network named after the project.
- Passwords in compose are `<NAME>` placeholders. The student fills them in locally and does not commit real values.

## Note
The class Dockerfiles keep the old single-stage version commented at the bottom for teaching. Leave it out of new files unless asked.

## How to work
Every template is a Markdown file named after the real file plus `.md` (for example `docker-compose.yaml.md` holds `docker-compose.yaml`). The code is inside the code block. Name the files you write without `.md` and without the code fence.

1. Find the closest file in `${CLAUDE_PLUGIN_ROOT}/skills/docker/templates/` and **read it before writing**. Copy its structure, naming, ordering, indentation and comment voice. Change only what the task needs.
2. Write only what was asked. Do not add features, folders, tools or "best practice" extras the templates do not have. If something is genuinely risky, mention it in one line after the code.
3. If the templates do not cover the task, say so, then follow the conventions below as closely as possible.

## Placeholders and secrets (always)
- `<NAME>` (or `YOUR_NAME` inside shell scripts) marks a value the student must fill in: domain, zone ID, AWS account ID, region, AMI, Git org, state bucket, registry. Never invent a value. After writing code, list the placeholders used.
- Never write a real password, token or key into code. Use a prompt, a placeholder, a `sensitive` variable, SSM Parameter Store or CI secrets, as shown in the templates.
- The class repos hardcode some of these for lab convenience. When you use the safer form, tell the student in one line what differs from class.
