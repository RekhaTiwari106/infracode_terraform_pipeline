variable "rgs" {
  type = map(object({
    name       = string
    location   = string
    managed_by = optional(string)
    tags       = optional(map(string))
  }))
}
variable "storage_accounts" { # for storage account module
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = map(string)

  }))
}
variable "virtual_network_test" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    subnet = optional(list(object({
      name             = string
      address_prefixes = list(string)
    })))
  }))
}
variable "vms" {
  description = "A map of VM configurations"
  type = map(object({
    VM_name              = string
    subnet_name          = string
    virtual_network_name = string
    location             = string
    resource_group_name  = string
    nic_name             = string
  }))
}

