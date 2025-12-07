// ---------------- City Input Demo ----------------
const cityInput = document.getElementById("cityInput");
const getWeatherBtn = document.getElementById("getWeatherBtn");
const weatherDisplay = document.getElementById("weatherDisplay");

getWeatherBtn.addEventListener("click", () => {
    const city = cityInput.value.trim();
    if (!city) {
        weatherDisplay.textContent = "Enter a city!";
        return;
    }

    // Lista demo me disa qytete
    const cities = {
        "London": {temp: 12, desc: "Cloudy", icon: "03d"},
        "Tirana": {temp: 25, desc: "Sunny", icon: "01d"},
        "Prishtina": {temp: 20, desc: "Partly cloudy", icon: "02d"},
        "Berlin": {temp: 10, desc: "Rainy", icon: "09d"},
        "Rome": {temp: 28, desc: "Sunny", icon: "01d"}
    };

    const data = cities[city];
    if (!data) {
        weatherDisplay.textContent = "City not found";
        return;
    }

    weatherDisplay.innerHTML = `
        <p><strong>${city}</strong></p>
        <p>Temperature: ${data.temp}°C</p>
        <p>${data.desc}</p>
        <img src="https://openweathermap.org/img/wn/${data.icon}@2x.png">
    `;
});

// ---------------- Lat/Lon Demo ----------------
const getCoordsWeatherBtn = document.getElementById("getCoordsWeatherBtn");
const coordsWeatherDisplay = document.getElementById("coordsWeatherDisplay");

// Demo coordinates (London)
const lat = 51.5085;
const lon = -0.1257;

getCoordsWeatherBtn.addEventListener("click", () => {
    // Simulimi i motit (pa API) për demo
    const data = {
        temp: 12,
        desc: "Cloudy",
        icon: "03d"
    };

    coordsWeatherDisplay.innerHTML = `
        <p><strong>Lat: ${lat}, Lon: ${lon}</strong></p>
        <p>Temperature: ${data.temp}°C</p>
        <p>${data.desc}</p>
        <img src="https://openweathermap.org/img/wn/${data.icon}@2x.png">
    `;
});
