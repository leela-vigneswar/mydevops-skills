# MyDevOps coding style

Six skills that make Claude Code write code in the JoinDevOps (DAWS 90s) class style: shell-script, terraform, ansible, docker, kubernetes (with Helm and Argo CD) and cicd (Jenkins and GitHub Actions).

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

## Placeholders
`<NAME>` (in shell scripts `YOUR_NAME`) means fill in your own value: `DOMAIN_NAME`, `ZONE_ID`, `AWS_ACCOUNT_ID`, `AWS_REGION`, `AMI_ID`, `AMI_OWNER_ID`, `GIT_ORG`, `TF_STATE_BUCKET`, `DOCKER_REPO`, `MY_PUBLIC_IP`, `IAM_POLICY_ARN`, `BASE64_VALUE`, `JIRA_PROJECT_KEY`, `RDS_ENDPOINT`, `MYSQL_ROOT_PASSWORD`, `RABBITMQ_PASSWORD`. Do not commit real passwords.

## Differences from the class repos
- Passwords are prompted for, left as placeholders, or read from sensitive variables, SSM or CI secrets.
- Account-specific values are placeholders.
- The bastion role has a policy placeholder instead of administrator access; SSH rules use your own IP.
- A few small bugs are fixed or listed in each skill under "Do not copy".

## Limits
- Review generated code before running it. Output is similar in style, not identical every time.
- Templates were syntax-checked, not run against AWS or a cluster.
- Monitoring and observability configs are not covered.

## License
MIT
