# Frankfurter Currency Converter

## Author
Name: Brian Shimmer  
Student ID: 25752306

## Description
This project is a Streamlit web application that performs real-time and historical currency conversion using the [Frankfurter API](https://www.frankfurter.app).  

The app allows users to:
- Select a base currency, a target currency, and an amount.
- Fetch the latest conversion rate and display the converted amount.
- Fetch historical conversion rates for a selected past date.
- View both the direct and inverse conversion rates in a single-line format.
- Visualize historical exchange rate trends over a date range with interactive charts.

Challenges faced:
- Understanding and handling the Frankfurter API endpoints, including missing data for weekends or holidays.
- Structuring the project into multiple Python files for modularity and maintainability.
- Formatting the output exactly as required by the assignment specifications.
- Displaying historical trends clearly without overcrowding the x-axis.

Future improvements:
- Adding more advanced interactive visualizations and statistical analyses.
- Allowing batch conversions to multiple currencies simultaneously.
- Enhancing error handling and notifications for unsupported dates or currencies.

## How to Setup
1. Clone or download this repository.
2. Ensure you are using **Python 3.8+**.
3. Install required packages:
   ```bash
   pip install streamlit requests plotly pandas

## How to Run the Program

-Navigate to the project folder in your terminal, then run: streamlit run app.py

-Streamlit will launch a local web server and provide a URL (e.g., http://localhost:8501) to open in your browser.

-Example workflow in the app:

Enter an amount (e.g., 100).

Select a base currency (e.g., AUD) and a target currency (e.g., BGN).

-Click Get latest conversion rate.

-Example output:
The conversion rate on 2023-07-10 from AUD to BGN was 118.62 So 100.00 in AUD correspond to 11862.00 in BGN The inverse rate was 0.0084

Select a historical date or a range of dates and click Fetch historical rate or Show historical trend to see past conversion rates and interactive charts.

## Project Structure

app.py — main Streamlit script managing the UI, user input, and chart display.
api.py — helper module for making HTTP requests to the Frankfurter API with error handling.
frankfurter.py — functions for fetching available currencies, latest rates, single historical rates, and historical ranges.
currency.py — helper functions to format conversion results in the assignment-required format.
README.md — project description, setup instructions, and usage guide.

## Citations

Frankfurter API Documentation: https://www.frankfurter.app/docs
Streamlit Documentation: https://docs.streamlit.io
Requests Library Documentation: https://docs.python-requests.org
Plotly Documentation: https://plotly.com/python/