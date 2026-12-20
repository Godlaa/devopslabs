FROM python:3.10-alpine

WORKDIR /code

ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 5000

COPY app.py .

ARG APP_VERSION=v1
ENV APP_VERSION=$APP_VERSION

CMD ["flask", "run"]
