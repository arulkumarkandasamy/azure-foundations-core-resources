variable "region" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "tags" {
  description = "Change one of these in the demo, and look at the plan."
  type        = map(string)
  default = {
    project = "learning"
    session = "03"
  }
}
