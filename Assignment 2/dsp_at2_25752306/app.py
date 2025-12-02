import streamlit as st
from datetime import date
from frankfurter import get_currencies, get_latest_rate, get_historical_rate,get_historical_range
from currency import format_output
import pandas as pd
import plotly.express as px

st.set_page_config(page_title="Frankfurter Currency Converter", layout="centered")
st.title("FX Currency Converter")
st.write("Select currencies, enter an amount and either fetch the latest rate or a historical rate for a specific date.")

# Load currencies (cached)
@st.cache_data
def load_currencies():
    return get_currencies()

currencies = load_currencies() 
code_list = sorted(currencies.keys())



# All inputs in a single column (stacked)
from_amount = st.number_input(
    "Enter the amount to convert",
    min_value=0.0,
    value=100.0,
    format="%.2f"
)

from_currency = st.selectbox(
    "From currency",
    code_list,
    index=code_list.index("USD") if "USD" in code_list else 0
)

to_currency = st.selectbox(
    "To currency",
    code_list,
    index=code_list.index("EUR") if "EUR" in code_list else 0
)

st.markdown(" ")

# Latest rate button
if st.button("Get latest conversion rate"):
    try:
        latest = get_latest_rate(from_currency, to_currency)
        rate = latest["rate"]
        rate_date = latest["date"]
        text = format_output(rate_date, from_currency, to_currency, rate, from_amount)
        st.text_area("Result", value=text, height=140)
    except Exception as e:
        st.error(f"Error fetching latest rate: {e}")

st.markdown("---")

# Historical rates
hist_date = st.date_input(
    "Historical date (past only)",
    value=date.today(),
    max_value=date.today()
)
st.markdown(" ")

# Button
if st.button("Get historical rate"):
    hist_date_str = hist_date.isoformat()
    try:
        hist = get_historical_rate(from_currency, to_currency, hist_date_str)
        rate = hist["rate"]
        rate_date = hist["date"]
        text = format_output(rate_date, from_currency, to_currency, rate, from_amount)
        
        # 3️⃣ Result text area
        st.text_area("Historical result", value=text, height=140)
    except Exception as e:
        st.error(f"Error fetching historical rate: {e}")

st.markdown("---")

#Historical trend chart

st.markdown("## Historical Trend Chart")

start_date = st.date_input("Start date", value=date(2023, 1, 1))
end_date = st.date_input("End date", value=date.today(), max_value=date.today())

st.markdown(" ")

if st.button("Show historical trend"):
    try:
        hist_rates = get_historical_range(from_currency, to_currency, start_date.isoformat(), end_date.isoformat())
        if not hist_rates:
            st.warning("No data available for the selected period.")
        else:
            df = pd.DataFrame.from_dict(hist_rates, orient="index", columns=[f"{from_currency}->{to_currency}"])
            df.index = pd.to_datetime(df.index)
            fig = px.line(df, x=df.index, y=df.columns[0],
                          labels={'x': 'Date', 'y': f'{from_currency}->{to_currency}'},
                          title='Historical Exchange Rate')
            fig.update_layout(xaxis_tickangle=0,xaxis=dict(tickformat="%b %Y"))
            st.plotly_chart(fig, use_container_width=True)

    except Exception as e:
        st.error(f"Error fetching historical trend: {e}")


st.markdown("---")
