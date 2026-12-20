# П09 — Kubernetes

[Приложение из П08](../lab08-docker-compose/flask-redis/) в minikube.
Для Flask — Deployment на пять реплик и Service типа LoadBalancer,
для Redis — одна реплика и ClusterIP. В ответе Flask видны версия образа и имя пода.

```bash
minikube start --driver=docker
./scripts/build-images.sh v1
./scripts/deploy.sh
minikube tunnel
```

Обновление и откат

```bash
./scripts/update.sh v5
./scripts/rollback.sh
```
