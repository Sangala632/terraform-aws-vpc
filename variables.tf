variable "project" {
    type = string
}

variable "environment" {
    type = string
}

variable "vpc_tags" {
    type = map(string)
    default = {}
}

variable "igw_tags" {
    type = map(string)
    default = {}
}
    
    
variable "cidr_block" {
    default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
    type = list(string)
}

variable "public_subnet_tags" {
    type = map(string)
    default = {}
}

variable "private_subnet_cidrs" {
    type = list(string)
}

variable "private_subnet_tags" {
    type = map(string)
    default = {}
}
variable "database_subnet_cidrs" {
    type = list(string)
}

variable "database_subnet_tags" {
    type = map(string)
    default = {}
}
variable "Eip_tags" {
    type = map(string)
    default = {}
}
    
variable "Nat_tags" {
    type = map(string)
    default = {}
}
    
variable "public_route_table" {
    type = map(string)
    default = {}
}

variable "private_route_table" {
    type = map(string)
    default = {}
}

variable "database_route_table" {
    type = map(string)
    default = {}
}

variable "is_peering_required" {
    default = false
}

variable "vpc_peering_tags" {
    type = map(string)
    default = {}
}

   
    
    

