from unittest.mock import Mock

from application import application


def test_index():
    respond = Mock()
    body = application({"PATH_INFO": "/"}, respond)
    assert respond.call_args.args[0] == "200 OK"
    assert b"<h1>Hello," in body[0]


def test_missing_page():
    respond = Mock()
    application({"PATH_INFO": "/missing"}, respond)
    assert respond.call_args.args[0] == "404 Not Found"
