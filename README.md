# KVM Local Cluster (Debian 13 + Cloud-Init)

Скрипт автоматически разворачивает локальный кластер виртуальных машин на базе **KVM/libvirt** с использованием **Debian 13 cloud image** и **cloud-init**.

Проект предназначен для локальных DevOps-лабораторий:

* тестирование Ansible
* обучение Kubernetes
* эксперименты с Terraform
* отработка сетевых конфигураций

---

# Архитектура

После запуска создаётся 3 виртуальные машины.

| VM     | IP              |
| ------ | --------------- |
| master | 192.168.122.101 |
| node-1 | 192.168.122.102 |
| node-2 | 192.168.122.103 |

Сеть используется стандартная libvirt:

```
192.168.122.0/24
```

```
Host
 │
 libvirt
 │
 ├── master 192.168.122.101
 ├── node-1 192.168.122.102
 └── node-2 192.168.122.103
```

Все машины создаются из одного **Debian 13 cloud image** через **backing qcow2 диски**, что экономит место на диске.

---

# Требования

Debian / Ubuntu с установленными пакетами:

```
qemu-kvm
libvirt-daemon-system
virtinst
cloud-image-utils
wget
nmap
```

Установка:

```
sudo apt update
sudo apt install -y qemu-kvm libvirt-daemon-system virtinst cloud-image-utils wget nmap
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
3. сгенерирует cloud-init конфигурации
4. создаст VM через virt-install
5. назначит статические IP

Время запуска: ~1-3 минуты.

---

# Подключение к VM

Консоль через libvirt:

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

# SSH подключение

После загрузки cloud-init:

```
ssh debian@192.168.122.101
ssh debian@192.168.122.102
ssh debian@192.168.122.103
```

Проверить доступность можно так:

```
sudo nmap -sn 192.168.122.0/24
```

---

# Очистка кластера

Удаление всех VM и дисков:

```
./cluster.sh 0
```

Будет удалено:

* виртуальные машины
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

# Что используется

* KVM
* libvirt
* virt-install
* cloud-init
* Debian Cloud Images

---

# Возможные улучшения

* SSH ключи вместо пароля
* Terraform + libvirt provider
* Ansible bootstrap
* автоматическая установка Kubernetes
* dynamic inventory

---

# Пример использования

Этот кластер можно использовать как базу для:

* Kubernetes lab
* Ansible playbooks
* CI/CD тестов
* DevOps обучения

---

# Лицензия

MIT
