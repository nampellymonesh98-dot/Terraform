variable "resource_group_name" {
  description = "The name of the Azure Resource Group."
  type        = string
  default     = "RG-Terraform"
}

variable "location" {
  description = "The Azure location of the Resource Group."
  type        = string
  default     = "eastus"
}
