variable "rgname" {
    default = "rg-terraform"
  
}
variable "location" {
    default = "eastus"
  
}
variable "vnetname" {
    default = "vnet-terraform"
  
}
variable "vnetaddress" {
    default = ["10.1.0.0/16"]
}

variable "subnetname" {
    default = "subnet-terraform"
  
}
variable "subnetaddress" {
    default = ["10.1.1.0/24"]
}

variable "pipname" {
    default = "pip-terraform"
  
}
variable "nicname" {
    default = "nic-terraform"
  
}
variable "nsgname" {
    default = "nsg-terraform"
  
}
variable "vmname" {
    default = "vm-terraform"
  
}