# 🌦️ Ballerina Weather Integration API

A small integration project built with **Ballerina** to explore how the language handles service-to-service communication and API chaining.

The project takes a city name, converts it into geographic coordinates using a **geocoding API**, and then uses those coordinates to retrieve the city's current weather from a **weather API**.

## 🔄 How It Works

The project follows a simple API integration flow:

**City Name → Geocoding API → Latitude & Longitude → Weather API → Current Weather**


## 🚀 Features

* Get current weather information for a city
* Convert city names into coordinates through geocoding
* Chain multiple API calls together
* Compare the current weather of two cities
* Identify which city is currently warmer
* Reuse common API integration logic
* Handle errors using Ballerina's `check` keyword

## 📌 Endpoints

### Get Weather

Retrieves current weather information for a given city.

```http
GET /city?name=Colombo
```

The city name is first sent to the geocoding service. The returned latitude and longitude are then passed to the weather service to retrieve current conditions.

### Compare Two Cities

Compares the current temperature of two cities and identifies which one is warmer.

```http
GET /compare?city1=Colombo&city2=London
```

The response contains weather information for both cities along with the name of the warmer city.

## 🛠️ Technologies Used

* **Ballerina** – Service integration and API development
* **Geocoding API** – Converts city names into geographic coordinates
* **Weather API** – Provides current weather information

## 💡 Key Learning

The main goal of this project was to understand **API chaining** in Ballerina, where the output of one API becomes the input for another.

It also provided hands-on experience with Ballerina's `check` keyword for concise error propagation and demonstrated how reusable functions can simplify integration logic.

This may be a small project, but it helped demonstrate how Ballerina is designed for building systems that communicate with and integrate multiple services.
