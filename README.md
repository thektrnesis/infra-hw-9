# Terraform: модульная инфраструктура

## Окружения

- `core`: общий `router`, общий `load balancer`, `floating IP` на VIP.
- `prod`: 4 VM (`2x frontend + 2x backend`), listener `80`.
- `dev`: 2 VM mixed-role, listener `88`.
- Состояния окружений хранятся в S3 backend (`hw-bucket`), связь между окружениями через `terraform_remote_state`.

## Инициализация

1. Terraform `>= 1.10`.
2. Заполнить `terraform.tfvars` в 3 окружениях
3. Экспортировать ключи S3: `source scripts/s3-credentials.sh`

## Развёртывание

```bash
cd environments/core
terraform init -reconfigure
terraform apply

cd ../prod
terraform init -reconfigure
terraform apply

cd ../dev
terraform init -reconfigure
terraform apply
```

## Проверка

```bash
curl -sS "http://$(terraform output -raw floating_ip_address):80/"
curl -sS "http://$(terraform output -raw floating_ip_address):88/"
```

## Тесты
(модуль network)

```bash
terraform -chdir="modules/network/tests" init -backend=false
terraform -chdir="modules/network/tests" test
```

## Разбор

```bash
cd environments/dev && terraform destroy
cd ../prod && terraform destroy
cd ../core && terraform destroy
```
