# AWS Cloud Architect Project

This project is about creating AWS multi-account infrastructure for a fictional company. Implementation is divided
into a couple of stages.

## Stages

- ✅ Stage 01: Build the Network
- ⏳ Stage 02: Configure VPC Peering and DNS Connectivity
- ☐ Stage 03: Troubleshoot Network Connectivity Issues
- ☐ Stage 04: Creating and Managing Multiple AWS Accounts using AWS Organizations
- ☐ ...

# Prerequisites

- **AWS accounts**. I am using **AWS Organizations** (which isolates environments like `sandbox-a1`, `sandbox-a2`,  `development`, `staging`, and `production` into separate AWS accounts) and **AWS IAM Identity Center (SSO)** with separate profiles per account and privilege level.
- **Terraform**
- **tflint** - optional
- **chekov** - optional
- **Node** - optional (for local scripts)
- **draw.io** - optional (for diagrams)

# Guardrails and security boundaries

I have decided to implement some (naive) local guardrails against accidents and a bit more strict security boundaries.

For working with a `sandbox-*` accounts, I allow storing access credentials locally and using an experimental wrapper script (WIP). For other accounts, I decided to look into implementing the use of GitHub Actions and a process for approving changes to infrastructure configuration before they are deployed. To start with, I’ll be my own teammate and approve my own PRs to protected branches :)

# Configuring AWS SSO Authentications

You should configure your AWS CLI SSO profile and verify it is working before touching Terraform.

If AWS CLI SSO is not yet configured on your machine, invoke `aws configure sso` and follow instructions.

Then you can log in and verify authentication by issuing following commands.

```shell
aws sso login --profile <your-sso-profile>
```

```shell
aws sts get-caller-identity --profile <your-sso-profile>
```

# Bootstraping

Follow bootstraping instructions [here](docs/bootstrap/README.md).

# Creating infractructure with Terraform

Instructions to run Terraform are [here](docs/infra/README.md).