variable "name" {
  type        = string
  description = "Caller-selected resource name; never silently truncated."
  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 64 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]+$", var.name))
    error_message = "Use 2–64 letters, numbers, or hyphens, starting with a letter or number."
  }
}
variable "context" {
  type        = object({ resource_group_name = string, location = string, tags = map(string) })
  description = "Existing resource group placement and caller-owned tags."
  validation {
    condition     = try(var.context.tags.managed_by == "terraform" && length(var.context.tags.environment) > 0 && length(var.context.tags.repo) > 0, false)
    error_message = "Tags must include environment, managed_by=terraform, and repo."
  }
}
variable "address_space" {
  type        = list(string)
  description = "Non-overlapping IPv4 VNet address spaces."
  validation {
    condition     = length(var.address_space) > 0 && alltrue([for c in var.address_space : can(cidrnetmask(c))])
    error_message = "Supply valid IPv4 CIDRs."
  }
}
variable "subnets" {
  type        = map(object({ name = string, address_prefixes = list(string), private_endpoint_network_policies = optional(string, "Disabled") }))
  description = "Subnet declarations indexed by stable caller keys."
  validation {
    condition     = alltrue(flatten([for s in values(var.subnets) : [for c in s.address_prefixes : can(cidrnetmask(c))]])) && alltrue([for s in values(var.subnets) : length(s.address_prefixes) > 0])
    error_message = "Each subnet needs valid IPv4 CIDRs."
  }
  validation {
    condition     = alltrue([for s in values(var.subnets) : contains(["Disabled", "Enabled", "NetworkSecurityGroupEnabled", "RouteTableEnabled"], s.private_endpoint_network_policies)])
    error_message = "Private endpoint network policies must be Disabled, Enabled, NetworkSecurityGroupEnabled or RouteTableEnabled."
  }
}
