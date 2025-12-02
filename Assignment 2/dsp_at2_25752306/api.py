# api.py
import requests

BASE_URL = "https://api.frankfurter.app"

class APIError(Exception):
    pass


def get(path: str, params: dict = None, timeout: int = 10) -> dict:
    url = BASE_URL.rstrip("/") + path
    try:
        resp = requests.get(url, params=params, timeout=timeout)
        resp.raise_for_status()
        return resp.json()
    except requests.RequestException as exc:
        raise APIError(str(exc)) from exc