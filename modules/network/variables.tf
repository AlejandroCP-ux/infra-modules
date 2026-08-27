variable "name" {
  description = "Name prefix for all network resources"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.100.0.0/16"
}

variable "public_subnets" {
  description = "Map of public subnets keyed by label"
  type = map(object({
    cidr = string
    az   = string
  }))
  default = {}
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default     = {}
}
