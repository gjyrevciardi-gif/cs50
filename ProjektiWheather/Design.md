# DESIGN.md

## Overview
WeatherNow is built using HTML, CSS, and JavaScript.  
It shows weather information using two demo methods:

1. City Input Demo
   - Uses a predefined list of cities with example temperature, description, and icons.
   - Ensures 100% reliability (no API fetch errors, no CORS issues).

2. Lat/Lon Demo
   - Shows weather for static coordinates (London) with example data.
   - Can be extended to fetch real data with a proper API key and server setup.

## Design Choices
- Simple UI to focus on displaying weather information.
- Error handling included for invalid city names.
- Fully functional offline for CS50 submission/demo.
