# azure-terraform-shared

Azure resources used by several projects. Currently the container registry.

App-specific resources belong in each project's own repository.

The resource group, state container and CI identities come from the bootstrap repository, so that has to be applied first.

## Workflows

| File | Trigger | Does |
|---|---|---|
| `pr.yml` | Pull request to `main` | Checks the code and shows the plan |
| `deploy.yml` | Push to `main` | Plans and applies |

The steps live in [github-workflows](https://github.com/tech4life-labs/github-workflows).
The GitHub environments and secrets are described in the `azure-terraform-bootstrap` README.

To run Terraform locally, for example to look at a plan:

```sh
terraform init
terraform plan
```

## Destroying

**This deletes the registry and every image in it.** Projects that use those images can't pull them anymore.

```sh
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
terraform init
terraform destroy
```

The resource group, state and logins stay. The next merge to `main` creates the registry again. To remove those too, see
"Destroying things" in the `azure-terraform-bootstrap` README.

## Using the registry from another project

Look it up instead of reading this repository's state. The project's CI identities need `Reader` on `rg-shared-prd1`.

```hcl
data "azurerm_container_registry" "shared" {
  name                = "crtech4lifeprd1"
  resource_group_name = "rg-shared-prd1"
}
```
