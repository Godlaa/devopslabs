# П12 — Terraform

Два окружения в Yandex Cloud — `env/dev` и `env/prod`.
В `dev` используется существующая подсеть `default-ru-central1-a`.
Для `prod` модуль `modules/vpc` создаёт сеть и подсеть `10.20.0.0/24`.

Модуль `modules/compute` создаёт по две ВМ Ubuntu в каждом окружении.
У `front` есть публичный адрес для SSH, у `back` — только внутренний.
Адреса всех ВМ доступны в `addresses`.

```bash
terraform init
terraform validate
terraform plan
terraform apply
terraform output addresses
terraform destroy
```
