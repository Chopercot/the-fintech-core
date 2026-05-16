variable "yc_token" {
  description = "OAuth-token for Yandex Cloud"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  type        = string
}

variable "folder_id" {
  type        = string
}

variable "zone" {
  type        = string
  default     = "ru-central1-a"
}

variable "ubuntu_image_id" {
  type        = string
  default     = "fd80le9bkv3lsbe77un1" # Ubuntu 22.04 LTS в Yandex Cloud
}
