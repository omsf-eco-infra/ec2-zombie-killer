# Bootstrap Deploy Repo

Reusable deployment-bootstrap module for a separate deployment repository that consumes a function package built from the lambdacron template.

This module creates the GitHub OIDC deploy role and manages required GitHub Actions secrets:

- `AWS_DEPLOY_ROLE_ARN`

Extension inputs are available for reuse in caller roots:

- `github_actions_secrets`
- `extra_permission_sets`
- `additional_policy_arns`
- `allowed_resource_name_prefixes`

Internally, this wrapper points at upstream `lambdacron//modules/github-deployer-role`.

Set `allowed_resource_name_prefixes` to the application-specific resource naming prefixes your downstream deployment repository manages. This should usually be something like `["my-app"]`, not the upstream `lambdacron` default.

Backend S3 policy attachment and backend secrets (`TF_STATE_BUCKET`, `TF_STATE_TABLE`) are intentionally not part of this module.
