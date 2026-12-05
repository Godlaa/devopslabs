import os
import socket

import redis
from flask import Flask, Response

app = Flask(__name__)
cache = redis.Redis(host=os.getenv("REDIS_HOST", "redis"))
version = os.getenv("APP_VERSION", "v1")
environment = os.getenv("ENV", "local")


@app.get("/")
def hello():
    count = cache.incr("hits")
    return (
        f"Привет! Версия: {version} | Посещений: {count} | "
        f"Хост: {socket.gethostname()} | Окружение: {environment}\n"
    )


@app.get("/metrics")
def metrics():
    count = int(cache.get("hits") or 0)
    return Response(
        "# TYPE view_count counter\n"
        f'view_count{{service="Flask-Redis-App"}} {count}\n',
        mimetype="text/plain",
    )
