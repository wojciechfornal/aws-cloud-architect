[← Back to main README](../../README.md)

# Bootstrap

## Set up a secure S3 bucket for a Terraform remote backend

> [!WARNING]
> Remember to use the appropriate AWS profile for the target account. For example, I am using `admin-sandbox-*` for the `sandbox-*` accounts (eg. `admin-sandbox-a1` for `sandbox-a1`, `admin-sandbox-a2` for `sandbox-a2` and so on), `admin-development` for the `development` account, etc. Terraform has dedicated separate profiles.

First authenticate with appropriate profile. I am using **AWS IAM Identity Center** and **Identity Federation**.

```shell
aws sso login --profile <your-sso-profile>
```

Examples use real bucket name and profile name I was using.

### Set env variables

```shell
export TF_BUCKET_NAME="wojciechfornal-aws-cloud-architect-b1a3c06cbdf8"
export AWS_REGION="us-east-1"
export AWS_PROFILE="admin-sandbox-a1"
```

### Create the S3 bucket

```shell
aws s3api create-bucket \
  --bucket "$TF_BUCKET_NAME" \
  --region "$AWS_REGION" \
  --create-bucket-configuration '{
    "Tags": [
      {"Key": "project-name", "Value": "aws-cloud-architect"},
      {"Key": "project-owner", "Value": "Wojciech Fornal"},
      {"Key": "environment", "Value": "sandbox-a1"}
    ]
  }' \
  --profile $AWS_PROFILE
```

### Block all public access

```shell
aws s3api put-public-access-block \
  --bucket "$TF_BUCKET_NAME" \
  --public-access-block-configuration \
  "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true" \
  --profile $AWS_PROFILE
```

### Enable bucket versioning

```shell
aws s3api put-bucket-versioning \
  --bucket "$TF_BUCKET_NAME" \
  --versioning-configuration Status=Enabled \
  --profile $AWS_PROFILE
```

### Apply the lifecycle policy

Let the S3 bucket keep only current and one previous version.

```shell
aws s3api put-bucket-lifecycle-configuration \
  --bucket "$TF_BUCKET_NAME" \
  --lifecycle-configuration '{
    "Rules": [
      {
        "ID": "keep-current-and-last-version",
        "Status": "Enabled",
        "Filter": {},
        "NoncurrentVersionExpiration": {
          "NewerNoncurrentVersions": 1,
          "NoncurrentDays": 1
        }
      }
    ]
  }' \
  --profile $AWS_PROFILE
```

### Enable server-side encryption

```shell
aws s3api put-bucket-encryption \
  --bucket "$TF_BUCKET_NAME" \
  --server-side-encryption-configuration '{
    "Rules": [{
      "ApplyServerSideEncryptionByDefault": {
        "SSEAlgorithm": "AES256"
      }
    }]
  }' \
  --profile $AWS_PROFILE
```

Bucket name(s) from here will be used in configuring Terraform backend. See [main README](../../README.md).