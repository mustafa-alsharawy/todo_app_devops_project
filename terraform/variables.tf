variable "region" {
  default = "eu-central-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  description = "SSH key pair name"
}

variable "public_key_path" {
  description = "Path to your public SSH key"
}

