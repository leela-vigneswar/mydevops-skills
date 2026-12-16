# MyDevOps coding style

Six skills that help Claude write code in the JoinDevOps class style: shell-script, terraform, ansible, docker, kubernetes (with Helm and Argo CD) and cicd (Jenkins and GitHub Actions).

## Install
```bash
/plugin install mydevops-coding-style --marketplace leela-vigneswar/mydevops-skills
```
On older Claude Code versions, add the marketplace first and then install:
```bash
claude plugin marketplace add leela-vigneswar/mydevops-skills
```
```bash
claude plugin install mydevops-coding-style@vignesh-devops-skills
```

## Use
Ask normally, for example "write a shell script to install redis" or "write a k8s manifest for a payment service". The matching skill loads by itself. To call one directly: `/mydevops-coding-style:terraform`.

## What the plugin runs and accesses
The plugin contains only instructions and example files in Markdown. It has no hooks, no MCP servers and no scripts of its own. It does not read, store or send any credential from your machine.

Some examples show how code that **you** write and run would log in to a service: CI pipelines use Jenkins credentials or GitHub secrets for GitHub, Jira, Argo CD and AWS ECR, Ansible reads passwords from AWS SSM Parameter Store, and Terraform takes passwords as sensitive variables. These run only if you copy them into your own project and configure those values there.

## Placeholders
`<NAME>` (in shell scripts `YOUR_NAME`) means fill in your own value: `DOMAIN_NAME`, `ZONE_ID`, `AWS_ACCOUNT_ID`, `AWS_REGION`, `AMI_ID`, `AMI_OWNER_ID`, `GIT_ORG`, `TF_STATE_BUCKET`, `DOCKER_REPO`, `MY_PUBLIC_IP`, `IAM_POLICY_ARN`, `BASE64_VALUE`, `JIRA_PROJECT_KEY`, `RDS_ENDPOINT`, `MYSQL_ROOT_PASSWORD`, `RABBITMQ_PASSWORD`. Do not commit real passwords.

## Limits
- Review generated code before running it. Output is similar in style, not identical every time.
- Examples were syntax-checked, not run against AWS or a cluster.
- Monitoring and observability configs are not covered.

## License
MIT
