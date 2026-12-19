# П12 — Terraform

Два окружения в Yandex Cloud — `env/dev` и `env/prod`.
Оба используют общие модули `modules/vpc` и `modules/compute`.

В каждом окружении своя сеть, подсеть и две ВМ Ubuntu. У front есть
публичный адрес для SSH, у back только внутренний. Адреса всех ВМ доступны в `addresses`.

```bash
terraform init
terraform validate
terraform plan
terraform apply
terraform output addresses
terraform destroy
```
