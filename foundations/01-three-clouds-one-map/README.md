# Session 1: Three clouds, one map

Session 1 of the [Azure sessions](../../README.md).

**Creates:** a resource group, `rg-learn-map`, with an empty virtual network, `vnet-learn-map`. The output `where_am_i` shows the account, the region and its zones.

**Cost:** free.

## Run it

[Sign in](../../README.md#sign-in) first, then run this in this folder:

```bash
terraform init
terraform plan      # read it before you go on
terraform apply
```

## Look for

- Every Azure resource lives in a resource group. A virtual network belongs to one region.
- The first run registers `Microsoft.Network` in the subscription, which can take a few minutes.

## Clean up

```bash
terraform destroy
```
