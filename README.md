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
│   └── lab07-2/lab7.webp
├── requirements-ci.txt
└── README.md
```

## Видеопрезентации

Лабораторные 2–3 и 4–5–7.1 объединены в общие записи. Формат — анимированный WebP.

| Лабораторная | Материалы | Запись |
| --- | --- | --- |
| 2–3 | [Docker Compose и cron](lab02-03/) | [2–3](presentations/lab02-03/Lab2-3.webp) |
| 4 | [Nginx через Ansible](lab04/) | [4–5–7.1](presentations/lab04-05-07-1/lab4-7.webp) |
| 5 | [Переменные и Nmap](lab05-nmap/) | [4–5–7.1](presentations/lab04-05-07-1/lab4-7.webp) |
| 7.1 | [Роль Nginx](lab07-nginx-role/) | [4–5–7.1](presentations/lab04-05-07-1/lab4-7.webp) |
| 7.2 | [GitHub Actions](.github/workflows/) | [7.2](presentations/lab07-2/lab7.webp) |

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

## Практические работы П07–П12

| Работа | Реализация |
| --- | --- |
| [П07. Docker](lab07-docker-basics/) | Nginx на HTTP и HTTPS, перевыпуск сертификата через reload |
| [П08. Docker Compose](lab08-docker-compose/) | Flask, Redis, Prometheus, Blackbox и дашборд Grafana |
| [П09. Kubernetes](lab09-kubernetes/) | Пять реплик Flask, Redis, LoadBalancer, RollingUpdate и откат |
| [П10. Helm и Kustomize](lab10-kubernetes-tools/) | Чарт мониторинга `promgra` и два окружения Flask с отдельными Redis |
| [П11. CI/CD](lab11-cicd/) | GitHub Actions, тестирование Python и Docker, публикация образа в Docker Hub и синхронизация через Argo CD |
| [П12. Terraform](lab12-terraform/) | Dev и prod в Yandex Cloud, в каждом сеть и две ВМ с доступом по SSH через front |
