# DevOps Virtualization Lab  
Локальная виртуализационная площадка для DevOps-практик на базе **KVM/QEMU + Cloud-Init**

## 🛠 Технологический стек
- Гипервизор: **KVM/QEMU + libvirt**  
- Хост: **Debian**  
- Гостевые ОС: **Debian 13 (trixie) cloud images**  
- Автоматизация: **Cloud-Init**, Bash-скрипты  
- Сеть: изолированная **NAT** (192.168.100.0/24) + DHCP  
- Управление: **virsh**, **virt-install**

## ✅ Что реализовано
- Установка и настройка KVM/QEMU + libvirt на Debian  
- Создание изолированной сети **rem_net** (NAT + DHCP)  
- Полная интеграция **Cloud-Init** (пользователи, SSH-ключи, hostname, пакеты)  
- Автоматический запуск ВМ **master** с:  
  - преднастроенным пользователем  
  - доступом по SSH-ключу  
  - статическим/динамическим IP в подсети  
- Полноценное управление через **virsh** и SSH

## 🔧 Приобретённые навыки
- Работа с KVM/QEMU/libvirt  
- Настройка виртуальных сетей (NAT, bridge)  
- Автоматизация ВМ через Cloud-Init  
- Управление дисковыми образами QCOW2  
- Bash-скрипты для CI-подобных задач  
- Снимки (snapshots), клонирование, резервное копирование ВМ

## 🚀 Планы развития
1. Kubernetes кластер (3–5 нод)  
2. Мониторинг: Prometheus + Grafana + Node Exporter  
3. Конфигурация через **Ansible**  
4. Локальный CI/CD (GitLab Runner / Jenkins / Woodpecker)  
5. Terraform + local provider (опционально)

## 📘 Быстрый старт (README)

```bash
# Подготовка cloud-init iso
cloud-localds seed.iso user-data.yaml meta-data.yaml

# Запуск через удобный скрипт
./start-vm.sh

# Основные команды virsh
sudo virsh start master
sudo virsh list --all
sudo virsh shutdown master       # gracefully
sudo virsh destroy master        # принудительно

# Снимки (рекомендуется перед экспериментами)
sudo virsh snapshot-create-as master stable --description "Стабильное состояние"
sudo virsh snapshot-list master
sudo virsh snapshot-revert master stable
sudo virsh snapshot-delete master stable

# Удаление (осторожно!)
sudo virsh undefine master --remove-all-storage