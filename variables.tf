variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
  default     = "rg-tf-learn"
}

variable "location" {
  description = "Azure region where to deploy into."
  type        = string
  default     = "centralus"
}

variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
}