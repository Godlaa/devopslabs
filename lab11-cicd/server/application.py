from pathlib import Path
from wsgiref.simple_server import make_server

INDEX = Path(__file__).with_name("index.html")


def application(environ, start_response):
    if environ["PATH_INFO"] != "/":
        start_response("404 Not Found", [("Content-Type", "text/plain")])
        return [b"Not found"]

    start_response("200 OK", [("Content-Type", "text/html; charset=utf-8")])
    return [INDEX.read_bytes()]


if __name__ == "__main__":
    with make_server("", 8000, application) as server:
        server.serve_forever()
