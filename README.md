# DevOps Labs

## Структура

```text
devopslabs/
├── lab02-03/                 # Docker Compose, Nginx, worker и cron
├── lab04/                    # Установка Nginx через Ansible
├── lab05-nmap/               # Сканирование порта 80 через Ansible
├── lab07-docker-basics/      # Docker: Nginx + HTTPS и перевыпуск сертификата
├── lab07-nginx-role/         # Роль Nginx с виртуальными хостами
│   └── roles/nginx_vhosts/
│       ├── defaults/
│       ├── tasks/
│       ├── handlers/
│       └── templates/
├── lab08-docker-compose/     # Compose: Flask+Redis и Prometheus+Grafana
├── lab09-kubernetes/         # minikube: Flask+Redis, сервисы и RollingUpdate
├── lab10-kubernetes-tools/   # Helm и Kustomize
├── lab11-cicd/               # Python, Docker Hub и Argo CD
├── lab12-terraform/          # Yandex Cloud, dev и prod
├── .github/workflows/
│   ├── cicd.yml
│   ├── release.yml
│   ├── devops_course_pipeline.yml
│   └── lint.yml
├── presentations/            # Видеопрезентации лабораторных
│   ├── lab02-03/Lab2-3.webp
│   ├── lab04-05-07-1/lab4-7.webp
│   ├── lab07-2/lab7.webp
│   ├── lab07-08/lab7-8.webp
│   ├── lab09-10/lab9-10.webp
│   ├── lab11/lab11.webp
│   └── lab12/lab12.webp
├── requirements-ci.txt
└── README.md
```

## Видеопрезентации

Лабораторные 2–3, 4–5–7.1, 7–8 и 9–10 объединены в общие записи. Формат — анимированный WebP.

| Лабораторная | Материалы | Запись |
| --- | --- | --- |
| 2–3 | [Docker Compose и cron](lab02-03/) | [2–3](presentations/lab02-03/Lab2-3.webp) |
| 4 | [Nginx через Ansible](lab04/) | [4–5–7.1](presentations/lab04-05-07-1/lab4-7.webp) |
| 5 | [Переменные и Nmap](lab05-nmap/) | [4–5–7.1](presentations/lab04-05-07-1/lab4-7.webp) |
| 7.1 | [Роль Nginx](lab07-nginx-role/) | [4–5–7.1](presentations/lab04-05-07-1/lab4-7.webp) |
| 7.2 | [GitHub Actions](.github/workflows/) | [7.2](presentations/lab07-2/lab7.webp) |
| 7 | [Docker и Nginx](lab07-docker-basics/) | [7–8](presentations/lab07-08/lab7-8.webp) |
| 8 | [Docker Compose и мониторинг](lab08-docker-compose/) | [7–8](presentations/lab07-08/lab7-8.webp) |
| 9 | [Kubernetes](lab09-kubernetes/) | [9–10](presentations/lab09-10/lab9-10.webp) |
| 10 | [Helm и Kustomize](lab10-kubernetes-tools/) | [9–10](presentations/lab09-10/lab9-10.webp) |
| 11 | [GitHub Actions и Argo CD](lab11-cicd/) | [11](presentations/lab11/lab11.webp) |
| 12 | [Terraform и Yandex Cloud](lab12-terraform/) | [12](presentations/lab12/lab12.webp) |

## Лабораторные 2–3: Docker Compose

Nginx отдаёт HTML-страницу на порту `80`. Контейнер worker получает изображения
покемонов из PokeAPI и обновляет общий HTML-файл при запуске и каждую минуту
через cron.

Запуск из корня репозитория:

```bash
docker compose -p devopslab2_3 -f lab02-03/docker-compose.yml up -d --build
docker compose -p devopslab2_3 -f lab02-03/docker-compose.yml ps
curl http://localhost/
```

## Лабораторная 4 — Nginx через Ansible

Playbook устанавливает Nginx, копирует `index.html` и включает сервис.
Управляющая VM — `10.0.2.5`, целевая — `10.0.2.6`; подключение по SSH
под пользователем `runner` с sudo. Примеры сетевых настроек находятся в `netplan/`.

Запуск на управляющей VM из каталога `lab04/`:

```bash
ansible-playbook -i inventory.ini install_nginx.yml
curl http://10.0.2.6/
```

## П05 — Переменные и Nmap

Playbook устанавливает Nmap на целевой VM и сканирует TCP-порт `80` по адресам
из `targets.txt`. Используются inventory, переменные, `loop`, `register` и `debug`.
По умолчанию проверяется `10.0.2.6:80` — Nginx из П04 на целевой VM.

Запуск на управляющей VM из корня репозитория:

```bash
ansible-playbook -i lab05-nmap/inventory.ini lab05-nmap/playbook.yml
```

## П07-1 — Роль Nginx

Роль разворачивает сайты `mehmat.ru`, `fizfak.ru` и `etis.com` на порту `8080`.
Список задаётся переменной `sites`; страницы и конфигурации создаются через
Jinja2-шаблоны в цикле. Изменение конфигурации вызывает reload через handler.
Сайты проверяются через curl с заголовком `Host`; повторный запуск
без изменений даёт `changed=0`.

Запуск на управляющей VM из корня репозитория:

```bash
ansible-playbook -i lab07-nginx-role/inventory.ini lab07-nginx-role/playbook.yml
curl -H 'Host: mehmat.ru' http://10.0.2.6:8080/
```

## П07-2 — GitHub Actions

- `devops_course_pipeline.yml` — при каждом push выполняет `echo`, `uptime`,
  `pwd` и `whoami` на Ubuntu runner.
- `lint.yml` — при push в `main` и Pull Request проверяет новые playbook и роль
  через `ansible-lint` и `ansible-playbook --syntax-check`.

Версии Ansible и ansible-lint для CI указаны в `requirements-ci.txt`.

## П07 — Docker и Nginx

Nginx в контейнере отдаёт статическую страницу по HTTP на порту `54321`
и по HTTPS на `54322`. Скрипт `renew-cert.sh` перевыпускает самоподписанный
сертификат и перезагружает конфигурацию Nginx без перезапуска контейнера.

```bash
cd lab07-docker-basics
./deploy.sh
curl http://localhost:54321/
curl -k https://localhost:54322/
./renew-cert.sh
```

## П08 — Docker Compose и мониторинг

Flask хранит счётчик посещений в Redis и отдаёт метрику `view_count` на `/metrics`.
Blackbox Exporter проверяет доступность приложения, `etis.psu.ru` и `student.psu.ru`.
Prometheus собирает метрики, Grafana показывает графики посещаемости и доступности.

```bash
cd lab08-docker-compose
./up.sh
curl http://localhost:8001/
curl http://localhost:8001/metrics
```

## П09 — Kubernetes

В minikube работают пять реплик Flask из П08 и один Redis. Сервис
`LoadBalancer` распределяет запросы между подами Flask на порту `8000`.
В ответе видны версия приложения, имя пода и общий счётчик посещений.

```bash
cd lab09-kubernetes
minikube start --driver=docker
./scripts/build-images.sh v1
./scripts/deploy.sh
kubectl get pods,svc
```

Для доступа к сервису в отдельном терминале запускается `minikube tunnel`.
Обновление до `v5` и откат к предыдущей версии выполняются из `lab09-kubernetes/`.

```bash
./scripts/update.sh v5
./scripts/rollback.sh
```

## П10 — Helm и Kustomize

Kustomize использует манифесты П09 и образ `flask:v5` для двух окружений.
В `dev` работают две реплики Flask на порту `54321`, в `prod` — пять на `8000`.
У каждого окружения свой Redis. Helm-чарт `promgra` разворачивает Prometheus,
Blackbox Exporter и Grafana. При обновлении чарта порт Grafana меняется с `3113` на `3456`.

```bash
cd lab10-kubernetes-tools
kubectl apply -k dev
kubectl apply -k prod
helm install promgra ./promgra
helm upgrade promgra ./promgra --set grafanaPort=3456
```

## П11 — CI/CD

HTTP-сервер на Python, два теста и Dockerfile.

- [CI](.github/workflows/cicd.yml) при pull request и push в `dev` или `develop`
  запускает pylint и pytest, собирает образ и сверяет ответ контейнера с `index.html`.
- [Release](.github/workflows/release.yml) при изменении сервера, манифестов или
  самого workflow в `main` публикует образ в Docker Hub с тегом SHA коммита
  и обновляет манифест в ветке `release`.
- [Argo CD](lab11-cicd/argocd.yaml) отслеживает ветку `release` и автоматически
  обновляет приложение в Kubernetes. Сервис доступен на порту `12345`.

## П12 — Terraform и Yandex Cloud

Terraform создаёт по две ВМ Ubuntu в окружениях `dev` и `prod`.
В `dev` используется существующая подсеть `default-ru-central1-a`,
для `prod` создаются отдельная сеть и подсеть `10.20.0.0/24`.
В каждом окружении у `front` есть публичный IP для SSH, у `back` — только внутренний.

```bash
cd lab12-terraform
terraform init
terraform validate
terraform plan
terraform apply
terraform output addresses
terraform destroy
```
