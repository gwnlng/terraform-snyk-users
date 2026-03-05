variable "snyk_api_token" {
  type        = string
  sensitive   = true
  description = "Snyk API token (needs org.membership.add and/or group.membership.add as needed)."
}

variable "snyk_base_url" {
  type        = string
  default     = "https://api.snyk.io"
  description = "Snyk API base URL. Leave empty for https://api.snyk.io"
}

# --- Org memberships: path to JSON file (array of { org_id, role_id, user_id }) ---
variable "org_memberships_file" {
  type        = string
  default     = "org_memberships.json"
  description = "Path to JSON file containing list of org memberships. Schema: [{ \"org_id\", \"role_id\", \"user_id\" }, ...]"
}

# --- Group membership variables (optional: set when using snykuser_group_membership) ---
variable "group_id" {
  type        = string
  default     = ""
  description = "Snyk group UUID for group membership."
}

variable "group_user_id" {
  type        = string
  default     = ""
  description = "User UUID to add to the group."
}

variable "group_role_id" {
  type        = string
  default     = ""
  description = "Role UUID to assign in the group (tenant roles)."
}

variable "cascade_delete" {
  type        = bool
  default     = false
  description = "When true, deleting group membership also deletes the user's org memberships within the group."
}
