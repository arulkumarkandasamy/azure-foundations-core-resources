variable "region" {
  description = "Azure region, in its short form."
  type        = string
  default     = "westeurope"
}

variable "tags" {
  description = "Labels on every resource, so that we can find them and their cost."
  type        = map(string)
  default = {
    project = "learning"
    session = "01"
  }
}
