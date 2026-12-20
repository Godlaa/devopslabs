# П11 — CI/CD

HTTP-сервер на Python, два теста и Dockerfile.

- [CI](../.github/workflows/cicd.yml) запускает pylint и pytest при push в
  `develop` или `dev` и при pull request. После этого собирает контейнер
  и сравнивает его HTTP-ответ с `index.html`.
- [Release](../.github/workflows/release.yml) при изменении сервера, манифестов
  или самого workflow в `main` публикует образ в Docker Hub с тегом SHA коммита
  и обновляет манифест в ветке `release`.
  Для публикации используются секреты `DOCKER_USERNAME` и `DOCKER_TOKEN`.
- [Argo CD](argocd.yaml) отслеживает каталог `lab11-cicd/k8s` в ветке `release`.
  Сервис доступен на порту `12345`.

```bash
pytest -q server
docker build -t devops-psu:local server
docker run --rm -p 12345:8000 devops-psu:local
```
