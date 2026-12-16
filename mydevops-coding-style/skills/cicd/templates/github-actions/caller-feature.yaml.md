# Template: github-actions/caller-feature.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
name: feature workflow
on:
  push:
  workflow_dispatch:
    
    # branches-ignore:
    #   - 'main'
jobs:
  feature-workflow:
    if: github.ref_name != 'main'
    uses: <GIT_ORG>/workflows/.github/workflows/nodejs-eks-feature.yaml@main
    with:
      project: roboshop
      component: catalogue

  main-workflow:
    if: github.ref_name == 'main'
    runs-on:  ubuntu-latest
    steps:
      - name: main workflow
        run: echo "this runs when a commit comes to main branch"
```
