# П10 — Helm и Kustomize

Два окружения на основе манифестов П09. У каждого свой Redis.
В dev работают две реплики Flask на порту `54321`, в prod — пять на `8000`.

Основа Helm-чарта `promgra` — стек мониторинга из П08 после `kompose convert --chart`.
Параметры Grafana заданы в `values.yaml`. Prometheus собирает метрики обоих окружений.

```bash
kubectl apply -k dev
kubectl apply -k prod
helm install promgra ./promgra
helm upgrade promgra ./promgra --set grafanaPort=3456
```
