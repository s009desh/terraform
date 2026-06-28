variable "k8s-version" {
  description = "k8s-version"
  type        = string
}

variable "access_key" {
  description = "access_key"
  type        = string

}

variable "secret_key" {
  description = "secret_key"
  type        = string

}


variable "region" {
  description = "region"
  type        = string

}

variable "owner" {
  description = "owner-name"
  type        = string
}

variable "environment" {
  description = "environment"
  type        = string
}

variable "cidr" {
  description = "cidr"
  type        = string
}

variable "availability_zones" {
  description = "availability_zones"
  type        = list(string)
}

variable "public_subnets" {
  description = "public_subnets"
  type        = list(string)
}

variable "private_subnets" {
  description = "private_subnets"
  type        = list(string)
}

variable "database_subnets" {
  description = "database_subnets"
  type        = list(string)
}