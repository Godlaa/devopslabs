# П08 — Docker Compose

Два стека в общей сети `lab08`. Flask хранит счётчик посещений
в Redis. Prometheus собирает метрику `view_count` и результаты проверок Blackbox.
В Grafana отображаются графики посещаемости и доступности.

```bash
./up.sh
curl http://localhost:8001/
curl http://localhost:8001/metrics
```

[Prometheus](http://localhost:9090/targets) · [Grafana](http://localhost:3001/d/flask-redis)
