variable "region" {
  description = "The region for this deployment"
  type        = string
  default     = "us-east-1"
}

variable "cidr" {
  description = "The cidr block for the vpc"
  type        = string
  default     = "10.14.0.0/16"
}

variable "vpc_cidr_base" {
  description = "The first two octets of your VPC IP"
  type        = string
  default     = "10.14"
}

variable "public_subnet_octets" {
  description = "Map of public subnet names to their third octet number"
  type        = map(number)
}

variable "private_subnet_octets" {
  description = "Map of private subnet names to their third octet number"
  type        = map(number)
}

