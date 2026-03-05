# Terraform Snyk Users

Terraform configuration that manages Snyk **organization** and **group** memberships using the [snykuser](https://github.com/snyk/snykuser-tf-provider) Terraform provider.

## Using the local provider

This project is intended to be used with the local provider build from:

```
/Users/gwunleong/CursorProjects/snykuser-tf-provider
```

### 1. Build the provider

From the provider repo:

```bash
cd /Users/gwunleong/CursorProjects/snykuser-tf-provider
go build -o terraform-provider-snykuser_0.1.0 .
```

### 2. Use a development override

Create a CLI config file (e.g. `terraform.rc` in this project or set `TF_CLI_CONFIG_FILE`) with a `dev_overrides` block so Terraform uses your local binary instead of the registry:

```hcl
provider_installation {
  dev_overrides {
    "registry.terraform.io/snyk/snykuser" = "/Users/gwunleong/CursorProjects/snykuser-tf-provider"
  }
  direct {}
}
```

The path must be the **directory** that contains the binary `terraform-provider-snykuser_0.1.0`.

### 3. Run Terraform

From this project:

```bash
cd /Users/gwunleong/CursorProjects/terraform-snyk-users
terraform init
terraform plan -var="snyk_api_token=YOUR_TOKEN" -var="org_id=ORG_UUID" -var="org_user_id=USER_UUID" -var="org_role_id=ROLE_UUID"
terraform apply ...
```

## Resources

- **`snykuser_org_membership`** – add a user to a Snyk organization with a role. Set `org_id`, `org_user_id`, and `org_role_id`.
- **`snykuser_group_membership`** – add a user to a Snyk group with a role. Set `group_id`, `group_user_id`, and `group_role_id`; optionally `cascade_delete`.

Only the resources whose variables you set will be created (see `main.tf` counts).

## Variables

| Variable          | Required | Description |
|-------------------|----------|-------------|
| `snyk_api_token`  | Yes      | Snyk API token (sensitive). |
| `snyk_base_url`   | No       | API base URL (default: https://api.snyk.io). |
| `org_id`          | For org  | Organization UUID. |
| `org_user_id`     | For org  | User UUID. |
| `org_role_id`     | For org  | Role UUID (org/tenant roles). |
| `group_id`        | For group| Group UUID. |
| `group_user_id`   | For group| User UUID. |
| `group_role_id`   | For group| Role UUID (tenant roles). |
| `cascade_delete`  | No       | For group: also remove org memberships in group on delete (default: false). |

## Import

- Org membership: `terraform import 'snykuser_org_membership.member[0]' "ORG_ID/MEMBERSHIP_ID"`
- Group membership: `terraform import 'snykuser_group_membership.member[0]' "GROUP_ID/MEMBERSHIP_ID"`
