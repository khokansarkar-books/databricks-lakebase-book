variable "loyalty_app_sp_id" {
  description = "Application ID of the loyalty app's service principal"
  type        = string
}

variable "unprotect_for_destroy" {
  description = "Set to true only to remove branch protection before terraform destroy"
  type        = bool
  default     = false
}
