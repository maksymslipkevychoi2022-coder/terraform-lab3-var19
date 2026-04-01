# Terraform Lab 3 (Slipkevych)

Цей проєкт автоматизує розгортання веб-сервера Apache на базі Ubuntu 24.04 в AWS VPC за допомогою Terraform.

## Варіант №19
- **VPC CIDR:** 10.19.0.0/16
- **Web Port:** 8888
- **Backend:** S3 (tf-state-lab3-slipkevych-maksym-19)

## Передумови (Prerequisites)
1. Встановлений **Terraform** (v1.5.7+).
2. Налаштований **AWS CLI** з правами AdministratorAccess.
3. Створений S3 бакет для зберігання стану.

## Використання
1. Ініціалізація проєкту:
   ```bash
   terraform init