# Template: argocd/root-app.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
# This is EKS level root app
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: root-app
  namespace: argocd
  # The finalizer enables cascading deletes (deleting this app deletes its resources)
  finalizers:
    - resources-finalizer.argocd.argoproj.io
spec:
  # The Argo CD project this application belongs to
  project: default

  source:
    repoURL: https://github.com/<GIT_ORG>/argocd-v1.git
    targetRevision: main
    path: bootstrap

  # Destination configuration pointing to the target cluster and namespace
  destination:
    server: https://kubernetes.default.svc
    namespace: argocd

  syncPolicy:
    automated:
      prune: true       # Automatically deletes resources no longer in Git
      selfHeal: true  
```
