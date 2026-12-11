# IaC with Terraform

My idea was to restrict local AWS SSO authentication and the experimental `scripts/tfw.ts` wrapper to the `sandbox-*` accounts only. Deployments to non-sandbox accounts (`development`, `staging`, `production`) must go exclusively through reviewed pull requests and GitHub Actions rather than ad-hoc local applies.

## Sandbox Terraform Execution and Validation Workflow

### 1. Authenticate via AWS SSO

Before running Terraform, authenticate with AWS, verify the identity is valid and pass the SSO profile via `AWS_PROFILE` environment variable. I am using the `terraform-<environment>` convention for Terraform profiles.
The `terraform-sandbox` identity has access to all `sandbox-*` accounts.

For example:

```shell
aws sso login --profile terraform-sandbox
aws sts get-caller-identity --profile terraform-sandbox
export AWS_PROFILE=terraform-sandbox
```
### 2. Initialize providers, backend, and .terraform.lock.hcl

```shell
terraform -chdir=infra/environments/sandbox init
```

### 3. Format and validate

I prefer my own formatting, but...

```shell
terraform fmt -recursive infra/
```

Following are optional steps but it is worth incorporating them into your habits (`validate` requires `init` to have run first).

```shell
terraform -chdir=infra/environments/sandbox validate
```

```shell
checkov -d infra/
```

### 4. Plan and apply (using a saved .tfplan file)

```shell
terraform -chdir=infra/environments/sandbox plan -out=sandbox.tfplan
terraform -chdir=infra/environments/sandbox apply sandbox.tfplan
rm -f infra/environments/sandbox/sandbox.tfplan
```

### 5. Let there be nothing...except the remote state ;)

```shell
terraform -chdir=infra/environments/sandbox destroy
```