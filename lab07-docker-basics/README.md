# П07 — Docker

Образ Nginx со статической страницей. Сертификат подключён через том.
После перевыпуска Nginx перечитывает его без перезапуска контейнера.

```bash
./deploy.sh
curl http://localhost:54321
curl -k https://localhost:54322
./renew-cert.sh
```
