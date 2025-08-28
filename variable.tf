variable "location" {
  description = "The Azure region where the resources will be created"
  type        = string
  default     = "eastus"
}

variable "admin_username" {
  type = string
  default = "azureuser"
}

variable "admin_password" {
  type = string
  sensitive = true
}
