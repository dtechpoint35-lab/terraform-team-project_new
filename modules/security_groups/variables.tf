variable "sg_name" {
  description = "Security Group Name"
  type        = string
}

variable "allowed_cidr" {
  description = "Allowed CIDR Blocks"
  type        = list(string)
}