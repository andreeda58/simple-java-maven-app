# simple-java-maven-app

This repository is for the
[Build a Java app with Maven](https://jenkins.io/doc/tutorials/build-a-java-app-with-maven/)
tutorial in the [Jenkins User Documentation](https://jenkins.io/doc/).

The repository contains a simple Java application which outputs the string
"Hello world!" and is accompanied by a couple of unit tests to check that the
main application works as expected. The results of these tests are saved to a
JUnit XML report.

The `jenkins` directory contains an example of the `Jenkinsfile` (i.e. Pipeline)
you'll be creating yourself during the tutorial and the `jenkins/scripts` subdirectory
contains a shell script with commands that are executed when Jenkins processes
the "Deliver" stage of your Pipeline.

## AWS ECR workflow setup

The AWS workflow requires an IAM role trusted by the GitHub OIDC provider
(`token.actions.githubusercontent.com`). Configure its trust policy for
`sts:AssumeRoleWithWebIdentity`, audience `sts.amazonaws.com`, and subject
`repo:andreeda58/simple-java-maven-app:environment:docker-token`. Restrict
deployment branches in the `docker-token` GitHub environment to the branches
allowed to assume the role.

Set the repository or `docker-token` environment variable `AWS_ROLE_ARN` to the
role ARN (not an IAM policy ARN). Attach an ECR push policy to the role and
create the ECR repository named `<DOCKERHUB_USERNAME>/app` in `us-east-1`.
The workflow also uses the `DOCKERHUB_USERNAME` and `DOCKERTOKEN` secrets for
Docker Hub login.
