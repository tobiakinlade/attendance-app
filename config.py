import os
from urllib.parse import quote_plus


def database_url():
    explicit_url = os.getenv("DB_LINK")
    if explicit_url:
        return explicit_url

    username = os.getenv("DB_USERNAME")
    password = os.getenv("DB_PASSWORD")
    host = os.getenv("DB_HOST")
    port = os.getenv("DB_PORT", "5432")
    database = os.getenv("DB_NAME")

    if all((username, password, host, database)):
        return (
            f"postgresql+psycopg2://{quote_plus(username)}:{quote_plus(password)}"
            f"@{host}:{port}/{quote_plus(database)}?sslmode=require"
        )

    return None


class Config:
    SQLALCHEMY_DATABASE_URI = database_url()
    SQLALCHEMY_TRACK_MODIFICATIONS = False
