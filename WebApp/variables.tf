variable "name" {
  description = "The suffix used to construct the resource group, service plan, and web app names."
  type        = string
}

variable "location" {
  description = "The Azure location to deploy the Web App resources."
  type        = string
}
