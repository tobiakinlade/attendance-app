import os

os.environ["DB_LINK"] = "sqlite:///:memory:"

from app import create_app, db
from app.routes.auth import validate_email, validate_password


def test_login_page_loads():
    app = create_app()
    app.config.update(TESTING=True)

    with app.app_context():
        db.create_all()

    response = app.test_client().get("/login")

    assert response.status_code == 200


def test_password_validation():
    assert validate_password("StrongPass1") is True
    assert validate_password("weak") is False


def test_email_validation():
    assert validate_email("person@example.com") is True
    assert validate_email("not-an-email") is False
