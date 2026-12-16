---
name: cicd
description: Write or fix Jenkinsfiles, Jenkins shared libraries and GitHub Actions workflows in the JoinDevOps (DAWS 90s) style. Use for build, test, scan, push to ECR and deploy to EKS pipelines.
---

# CI/CD, JoinDevOps style

## Templates (in `templates/`)
| Task | Read |
|---|---|
| Jenkinsfile of a component | `jenkins/Jenkinsfile` |
| Shared library pipeline | `jenkins/shared-library/vars/nodejsEKSPipeline.groovy` (feature), `nodejsEKSMain.groovy` (main), `utils.groovy` |
| GitHub Actions caller | `github-actions/caller-feature.yaml` |
| Reusable workflows and composite actions | `github-actions/workflows/`, `github-actions/actions/` |

The library and workflow files are long. Read the whole file before editing.

## Rules
- A component Jenkinsfile stays tiny: `@Library`, `configMap [project, component]`, branch check, one library call.
- Declarative pipeline, labelled agent, `disableConcurrentBuilds()`, `timeout`.
- Stage names in kebab-case, in this order as needed: read-version, install-dependencies, unit-tests, library-scan, build-image, trivy-scan, push-image-to-ecr, dev-deploy, api-tests, raise-pr.
- Deploy: a Helm upgrade-or-install that waits up to 5 minutes, then a rollout status check.
- Credentials from Jenkins credentials or GitHub secrets, never in the file.
- GitHub: reusable workflow in a central `workflows` repo, called with `uses: <org>/workflows/.github/workflows/<file>@main`; report status with the `commit-status` action.

## Set up before these run
Jenkins: the shared library registered as `jenkins-shared-library`, the agent label, AWS credentials, plugins used by the steps. GitHub: the secrets listed at the top of each workflow, and your own `workflows` repo.

## Do not copy
- `printenv` in a pipeline, or committing its output.
- Skipping TLS certificate checks against Argo CD in real setups.
- A status step that refers to a commented-out step id.
- A main-branch job without an `if:` condition.

## How to work
Every template is a Markdown file named after the real file plus `.md` (for example `Jenkinsfile.md` holds `Jenkinsfile`). The code is inside the code block. Name the files you write without `.md` and without the code fence.

1. Find the closest file in the `templates/` folder next to this SKILL.md and **read it before writing**. Copy its structure, naming, ordering, indentation and comment voice. Change only what the task needs.
2. Write only what was asked. Do not add features, folders, tools or "best practice" extras the templates do not have. If something is genuinely risky, mention it in one line after the code.
3. If the templates do not cover the task, say so, then follow the conventions below as closely as possible.

## Placeholders and secrets (always)
- `<NAME>` (or `YOUR_NAME` inside shell scripts) marks a value the student must fill in: domain, zone ID, AWS account ID, region, AMI, Git org, state bucket, registry. Never invent a value. After writing code, list the placeholders used.
- Never write a real password, token or key into code. Use a prompt, a placeholder, a `sensitive` variable, SSM Parameter Store or CI secrets, as shown in the templates.
- The class repos hardcode some of these for lab convenience. When you use the safer form, tell the student in one line what differs from class.
