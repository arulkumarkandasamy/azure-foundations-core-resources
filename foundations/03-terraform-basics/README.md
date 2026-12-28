# Session 3: Terraform, from the first line to a module

Session 3 of the [Azure sessions](../../README.md).

**Creates:** a private storage account with one container, through the small module in [modules/private_bucket](modules/private_bucket/).

**Cost:** an empty bucket is free.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
terraform init
terraform plan      # read it before you go on
terraform apply
```

Then search for the name in the output `bucket_name` under Storage accounts in the console.

## Try it

1. Change `session` in `tags` in `variables.tf` and run `terraform plan`. Terraform changes the resource in place; it does not replace it.
2. On the storage account's Data protection page, turn off versioning for blobs by hand, and run `terraform plan` again. Terraform sees the difference and offers to put it back.
3. Open the output `bucket_address` without signing in. Access is refused.

## Clean up

```bash
terraform destroy
```

Listing the files in the portal needs a role such as Storage Blob Data Reader, because the account accepts no keys.
