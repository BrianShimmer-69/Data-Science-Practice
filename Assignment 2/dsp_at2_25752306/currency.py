# currency.py
from typing import Union


def format_number(x: Union[int, float]) -> str:
    if isinstance(x, float):
        # if very small or fractional, show up to 6 decimals, else 2 decimals
        if abs(x) < 1:
            return f"{x:.2f}".rstrip('0').rstrip('.')
        else:
            return f"{x:,.2f}" if abs(x) >= 1 else f"{x:.2f}".rstrip('0').rstrip('.')
    else:
        return str(x)


def format_output(date_str: str, from_curr: str, to_curr: str, rate: float, amount: float) -> str:
    to_amount = amount * rate
    inverse_rate = 1.0 / rate if rate != 0 else float('inf')

    rate_s = format_number(rate)
    to_amount_s = format_number(to_amount)
    amount_s = format_number(amount)
    inverse_s = format_number(inverse_rate)

    lines = []
    lines.append(f"The conversion rate on {date_str} from {from_curr} to {to_curr} was {rate_s}.")
    lines.append(f"So {amount_s} in {from_curr} correspond to {to_amount_s} in {to_curr}.")
    lines.append(f"The inverse rate was {inverse_s}.")

    return "\n".join(lines)