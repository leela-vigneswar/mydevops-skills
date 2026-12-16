---
name: kubernetes
description: Write or fix Kubernetes manifests, Helm charts and Argo CD applications in the JoinDevOps (DAWS 90s) style. Use for Deployments, Services, ConfigMaps, Secrets, StatefulSets, HPA, Ingress, namespaces, storage or GitOps.
---

# Kubernetes, Helm and Argo CD, JoinDevOps style

## Templates (in `templates/`)
| Task | Read |
|---|---|
| Stateless service | `app/catalogue/manifest.yaml` (or closest component) |
| Database with storage | `stateful/mongodb` or `stateful/mysql`, `02-ebs-sc.yaml` |
| Namespace | `01-namespace.yaml` |
| Helm chart | `helm/` |
| Argo CD app-of-apps | `argocd/` |
| Ingress with AWS ALB | `ingress/` |

## Manifest layout
`01-namespace.yaml`, then `<component>/manifest.yaml`, one multi-document file in this order: ConfigMap, Secret, Deployment or StatefulSet, Service, HPA. Include only the objects needed.

## Rules
- Labels `project`, `tier`, `component` (not `app.kubernetes.io`), repeated on the workload, selector, pod and Service selector.
- Object name = component name. Namespace = project (`roboshop`, or `roboshop-<env>` with Helm).
- Config via `envFrom`: `configMapRef` then `secretRef`.
- Keep the template's teaching comments (`# Pod`, `# service port`).
- Resources: requests equal limits, `100m` / `128Mi` for small services, unless asked otherwise.
- HTTP services use `readinessProbe` and `livenessProbe` on `/health` with a named port.
- Stateful: headless `<name>-headless` plus a ClusterIP Service, `volumeClaimTemplates`, the EBS StorageClass.
- HPA: `autoscaling/v2`, min 1, max 10.
- Helm: plain `.Values` only (no helpers), `values.yaml` + `values-<env>.yaml`.
- Argo CD: `root-app.yaml` -> `bootstrap/` -> `applications/<scope>/`, project `default`, resources finalizer, automated `prune` and `selfHeal`.

## Secrets
Base64 is not encryption. Leave `<BASE64_VALUE>` in committed files and tell the student to base64-encode the real value themselves (without a trailing newline), or to create the Secret directly in the cluster instead of committing it.

## Do not copy
- Helm `valueFiles` order: list `values.yaml` first and `values-<env>.yaml` after it, so the environment wins.
- `requests:` nested under `limits:`.
- Mixed `tier: database` and `tier: db`: keep one value per project.
- An HPA without `namespace`.

## How to work
Every template is a Markdown file named after the real file plus `.md` (for example `01-namespace.yaml.md` holds `01-namespace.yaml`). The code is inside the code block. Name the files you write without `.md` and without the code fence.

1. Find the closest file in the `templates/` folder next to this SKILL.md and **read it before writing**. Copy its structure, naming, ordering, indentation and comment voice. Change only what the task needs.
2. Write only what was asked. Do not add features, folders, tools or "best practice" extras the templates do not have. If something is genuinely risky, mention it in one line after the code.
3. If the templates do not cover the task, say so, then follow the conventions below as closely as possible.

## Placeholders and secrets (always)
- `<NAME>` (or `YOUR_NAME` inside shell scripts) marks a value the student must fill in: domain, zone ID, AWS account ID, region, AMI, Git org, state bucket, registry. Never invent a value. After writing code, list the placeholders used.
- Never write a real password, token or key into code. Use a prompt, a placeholder, a `sensitive` variable, SSM Parameter Store or CI secrets, as shown in the templates.
- The class repos hardcode some of these for lab convenience. When you use the safer form, tell the student in one line what differs from class.
