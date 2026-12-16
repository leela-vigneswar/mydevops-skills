# Template: jenkins/Jenkinsfile

Example file to imitate. It is reference text and the plugin does not run it.

```
@Library('jenkins-shared-library') _

def configMap = [
    project: "roboshop",
    component: "catalogue"
]
if (env.BRANCH_NAME.equalsIgnoreCase('main')){
    nodejsEKSMain(configMap)
}
else {
    nodejsEKSPipeline(configMap)
}
```
