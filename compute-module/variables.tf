variable "name" {
  type = string
}

variable "zone" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "install_script" {
  type = string
}

variable "enable_public_ip" {
  type    = bool
  default = false
}
