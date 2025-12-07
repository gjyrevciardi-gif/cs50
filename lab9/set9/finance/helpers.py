import os
import requests
import urllib.parse

from flask import redirect, render_template, session
from functools import wraps


def apology(message, code=400):
    """Render message as an apology to user."""
    def escape(s):
        """
        Escape special characters for display in templates.

        https://github.com/jacebrowning/memegen#special-characters
        """
        for old, new in [("-", "--"), (" ", "-"), ("_", "__"), ("?", "~q"),
                         ("%", "~p"), ("#", "~h"), ("/", "~s"), ("\"", "''")]:
            s = s.replace(old, new)
        return s
    return render_template("apology.html", top=code, bottom=escape(message)), code


def login_required(f):
    """
    Decorate routes to require login.

    https://flask.palletsprojects.com/en/1.1.x/patterns/viewdecorators/
    """
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if session.get("user_id") is None:
            return redirect("/login")
        return f(*args, **kwargs)
    return decorated_function


def lookup(symbol):
    """Look up quote for symbol using IEX API."""

    # Get API key from environment variable
    api_key = os.environ.get("API_KEY")
    if not api_key:
        print("API_KEY not set in environment")
        return None

    # Build URL for IEX Cloud API (or sandbox)
    url = f"https://api.iex.cloud/v1/data/core/quote/{urllib.parse.quote_plus(symbol)}?token={api_key}"

    try:
        response = requests.get(url)
        response.raise_for_status()
    except requests.RequestException:
        return None

    try:
        data = response.json()

        # IEX returns a list of dicts in this endpoint
        if isinstance(data, list) and len(data) > 0:
            quote = data[0]
            return {
                "name": quote.get("companyName", "N/A"),
                "price": float(quote.get("latestPrice", 0)),
                "symbol": quote.get("symbol", symbol.upper())
            }

        # Fallback if API structure is different
        elif isinstance(data, dict):
            return {
                "name": data.get("companyName", "N/A"),
                "price": float(data.get("latestPrice", 0)),
                "symbol": data.get("symbol", symbol.upper())
            }

        else:
            return None

    except (KeyError, TypeError, ValueError):
        return None


def usd(value):
    """Format value as USD."""
    return f"${value:,.2f}"
