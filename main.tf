# Read org memberships from JSON file. Schema: [{ "org_id", "role_id", "user_id" }, ...]
locals {
  org_memberships = jsondecode(file(var.org_memberships_file))
  # Map index -> item so for_each has stable string keys
  org_memberships_map = { for i, m in local.org_memberships : tostring(i) => m }
}

# Organization membership: one resource per entry in the JSON array.
resource "snykuser_org_membership" "member" {
  for_each = local.org_memberships_map

  org_id  = each.value.org_id
  user_id = each.value.user_id
  role_id = each.value.role_id
}

# Group membership: add a user to a group with a role.
resource "snykuser_group_membership" "member" {
  count = var.group_id != "" && var.group_user_id != "" && var.group_role_id != "" ? 1 : 0

  group_id       = var.group_id
  user_id        = var.group_user_id
  role_id        = var.group_role_id
  cascade_delete = var.cascade_delete
}

output "org_membership_ids" {
  value       = { for k, r in snykuser_org_membership.member : k => r.id }
  description = "Map of membership key (index) to created org membership UUID."
}

output "group_membership_id" {
  value       = one(snykuser_group_membership.member[*].id)
  description = "Created group membership UUID (only set when group membership resource is used)."
}
