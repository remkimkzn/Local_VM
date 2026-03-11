# KVM Local Cluster (QEMU + libvirt + Cloud-Init)

Скрипт автоматически разворачивает локальный кластер виртуальных машин на базе **QEMU/KVM** и **libvirt** с использованием **Debian 13 cloud image** и **cloud-init**.

Проект предназначен для локальных DevOps-лабораторий:

* тестирование Ansible
* обучение Kubernetes
* эксперименты с Terraform
* изучение инфраструктурной автоматизации

---

# Архитектура

После запуска создаётся 3 виртуальные машины.

| VM     | IP              |
| ------ | --------------- |
| master | 192.168.122.101 |
| node-1 | 192.168.122.102 |
| node-2 | 192.168.122.103 |

Используется стандартная NAT-сеть **libvirt**:

```
192.168.122.0/24
```

Архитектура:

```
Host (Linux)
 │
 ├─ QEMU/KVM (гипервизор)
 │
 └─ libvirt
     │
     ├── master 192.168.122.101
     ├── node-1 192.168.122.102
     └── node-2 192.168.122.103
```

Все виртуальные машины создаются из одного **Debian cloud image** с использованием **qcow2 backing files**, что значительно экономит место на диске.

---

# Технологии

В проекте используются:

* **QEMU** — эмулятор и гипервизор
* **KVM** — аппаратная виртуализация
* **libvirt** — управление виртуальными машинами
* **virt-install** — создание VM
* **cloud-init** — автоматическая настройка системы
* **qcow2** — формат дисков QEMU

---

# Требования

Система Debian / Ubuntu с установленными пакетами:

```
qemu-kvm
qemu-utils
libvirt-daemon-system
virtinst
cloud-image-utils
wget
nmap
```

Установка:

```
sudo apt update
sudo apt install -y \
qemu-kvm \
qemu-utils \
libvirt-daemon-system \
virtinst \
cloud-image-utils \
wget \
nmap
```

Проверка виртуализации:

```
kvm-ok
```

или

```
lsmod | grep kvm
```

Проверка libvirt:

```
sudo systemctl status libvirtd
```

---

# Установка

Клонировать репозиторий:

```
git clone https://github.com/username/kvm-local-cluster.git
cd kvm-local-cluster
```

Сделать скрипт исполняемым:

```
chmod +x cluster.sh
```

---

# Запуск

Создание кластера:

```
./cluster.sh
```

Скрипт автоматически:

1. скачает Debian cloud image
2. создаст qcow2 диски
3. создаст cloud-init конфигурацию
4. создаст виртуальные машины через **virt-install**
5. запустит VM в **QEMU/KVM**

Время развёртывания: **1–3 минуты**.

---

# Подключение к VM

Подключение к консоли:

```
sudo virsh -c qemu:///system console master
```

Данные для входа:

```
login: debian
password: debian123
```

Выход из консоли:

```
Ctrl + ]
```

---

# SSH доступ

После завершения **cloud-init** можно подключаться по SSH:

```
ssh debian@192.168.122.101
ssh debian@192.168.122.102
ssh debian@192.168.122.103
```

Проверить активные хосты:

```
sudo nmap -sn 192.168.122.0/24
```

---

# Очистка кластера

Удалить все виртуальные машины и диски:

```
./cluster.sh 0
```

Будут удалены:

* VM из libvirt
* qcow2 диски
* cloud-init ISO
* временные файлы

---

# Структура проекта

```
.
├── cluster.sh
└── README.md
```

---

# Возможные улучшения

* SSH ключи вместо пароля
* Terraform + libvirt provider
* Ansible bootstrap
* автоматическая установка Kubernetes
* dynamic inventory

---

# Использование

Этот кластер можно использовать как основу для:

* Kubernetes лаборатории
* обучения Ansible
* DevOps практики
* тестирования инфраструктурных скриптов

---

# Лицензия

MIT
