variable "name" {
  description = "Name of the storage account. It is part of a web address, so it must be unique in all of Azure."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Azure wants 3 to 24 lower-case letters and digits, without hyphens."
  }
}

variable "resource_group_name" {
  description = "Resource group for the storage account."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "versioning" {
  description = "Keep the old version when a file is overwritten or deleted."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags of the storage account."
  type        = map(string)
  default     = {}
}
