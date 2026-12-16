# JoinDevOps skills for Claude Code

Six skills that make Claude Code write code in the DAWS 90s class style: shell-script, terraform, ansible, docker, kubernetes (with Helm and Argo CD) and cicd (Jenkins and GitHub Actions).

## For the trainer: publish once
1. Create a GitHub repo, for example `claude-skills`.
2. Upload the contents of this folder to it, keeping the hidden `.claude-plugin` folders.

## For students: install
```bash
claude plugin marketplace add <github-owner>/claude-skills
claude plugin install joindevops-coding-style@joindevops-skills
```
Without GitHub: unzip, then run `claude plugin marketplace add ./joindevops-skills` from the folder above it.

## Use
Ask normally, for example "write a shell script to install redis" or "write a k8s manifest for a payment service". The matching skill loads by itself. To force one: `/joindevops-coding-style:terraform`.

## Placeholders
`<NAME>` (in shell scripts `YOUR_NAME`) means fill in your own value: `DOMAIN_NAME`, `ZONE_ID`, `AWS_ACCOUNT_ID`, `AWS_REGION`, `AMI_ID`, `AMI_OWNER_ID`, `GIT_ORG`, `TF_STATE_BUCKET`, `DOCKER_REPO`, `MY_PUBLIC_IP`, `IAM_POLICY_ARN`, `BASE64_VALUE`, `JIRA_PROJECT_KEY`, `RDS_ENDPOINT`, `MYSQL_ROOT_PASSWORD`, `RABBITMQ_PASSWORD`.

## Differences from the class repos
- Passwords come from environment variables, sensitive variables, `.env` or SSM.
- Account-specific values are placeholders.
- The bastion role has a policy placeholder instead of administrator access; SSH rules use your own IP.
- A few small bugs are fixed or listed in each skill under "Do not copy".

## Limits
- The same style and structure is the goal; Claude's output is not identical every time. Review before running.
- Templates were syntax-checked, not run against AWS or a cluster.
- Code is only as complete as the class repos. Monitoring/observability configs are not covered.
