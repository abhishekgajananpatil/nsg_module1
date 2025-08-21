variable "inbound_ports" {
  description = "Ports"
  type    = list(number)
 
}

variable "resource_group_name" {
  description = "This is for resource name Nomenclature"
  #default = "resource_group"
  type        = string
}


variable "resource_group_location" {
  description = "Resource Group Location"
  #default = "eastus"
  type        = string
  
}

