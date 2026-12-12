variable "name" {
  description = "Docker network name"
  type        = string
}

variable "internal" {
  description = "Restrict external network connectivity"
  type        = bool
  default     = true
}
