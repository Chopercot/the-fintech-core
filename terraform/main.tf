terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.80.0"
    }
  }
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

# Networks: Создаем виртуальную сеть (VPC)
resource "yandex_vpc_network" "fintech_net" {
  name = "fintech-network"
}

# Networks: Создаем подсеть
resource "yandex_vpc_subnet" "fintech_subnet" {
  name           = "fintech-subnet-a"
  zone           = var.zone
  network_id     = yandex_vpc_network.fintech_net.id
  v4_cidr_blocks = ["10.10.10.0/24"]
}

# Linux: Создаем ВМ для нашей K8s-ноды
resource "yandex_compute_instance" "k8s_node" {
  name     = "fintech-k8s-master"
  hostname = "k8s-master"
  zone     = var.zone

  resources {
    cores  = 4
    memory = 8 # Минимальный стандарт для развертывания K8s + сервисов
  }

  boot_disk {
    initialize_params {
      image_id = var.ubuntu_image_id
      size     = 50 # ГБ
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.fintech_subnet.id
    nat       = true # Публичный IP для нашего доступа (в проде так не делают, но для пет-проекта ок)
  }

  metadata = {
    # Автоматически прокидываем твой публичный SSH-ключ для доступа в Linux
    ssh-keys = "ubuntu:${file(pathexpand("~/.ssh/id_rsa.pub"))}"
  }
}
