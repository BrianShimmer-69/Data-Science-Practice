# frankfurter.py
from api import get, APIError


def get_currencies() -> dict:
    try:
        data = get('/currencies')
        # The API returns a JSON object where keys are currency codes.
        return data
    except APIError as e:
        raise


def get_latest_rate(from_currency: str, to_currency: str) -> dict:
    params = {"base": from_currency, "symbols": to_currency}
    try:
        data = get('/latest', params=params)
        # Response example: {"amount":1.0,"base":"USD","date":"2023-07-10","rates":{"EUR":0.918}}
        rate = data.get("rates", {}).get(to_currency)
        if rate is None:
            raise APIError(f"Rate not returned for {to_currency}")
        return {"date": data.get("date"), "rate": float(rate)}
    except APIError:
        raise


def get_historical_rate(from_currency: str, to_currency: str, date_str: str) -> dict:
    params = {"base": from_currency, "symbols": to_currency}
    try:
        data = get(f'/{date_str}', params=params)
        rate = data.get("rates", {}).get(to_currency)
        if rate is None:
            raise APIError(f"Rate not available for {to_currency} on {date_str}")
        return {"date": data.get("date"), "rate": float(rate)}
    except APIError:
        raise

def get_historical_range(from_currency: str, to_currency: str, start_date: str, end_date: str) -> dict:
    params = {"base": from_currency, "symbols": to_currency}
    try:
        data = get(f"/{start_date}..{end_date}", params=params)
        if "rates" not in data or not data["rates"]:
            raise APIError(f"No rates available for {from_currency}->{to_currency} in {start_date}..{end_date}")
        rates = {}
        for d, v in data["rates"].items():
            rate = v.get(to_currency)
            if rate is None:
                raise APIError(f"Rate not available for {to_currency} on {d}")
            rates[d] = float(rate)
        return rates
    except APIError:
        raise

