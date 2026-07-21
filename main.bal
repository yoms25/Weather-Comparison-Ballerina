import ballerina/http;

service /weather on new http:Listener(8080) {

    resource function get city(string name) returns json|error {
        return check self.getWeather(name);
    }

    resource function get compare(string city1, string city2) returns json|error {
        json weather1 = check self.getWeather(city1);
        json weather2 = check self.getWeather(city2);

        float temp1 = check weather1.weather.temperature;
        float temp2 = check weather2.weather.temperature;

        string warmer = temp1 > temp2 ? city1 : city2;

        return {
            "city1": weather1,
            "city2": weather2,
            "warmer": warmer
        };
    }

    function getWeather(string name) returns json|error {
        http:Client geoApi = check new ("https://geocoding-api.open-meteo.com");
        json geoResponse = check geoApi->get("/v1/search?name=" + name + "&count=1");

        json[] results = <json[]>check geoResponse.results;
        if results.length() == 0 {
            return {"error": "City not found"};
        }

        float lat = check results[0].latitude;
        float lon = check results[0].longitude;

        http:Client weatherApi = check new ("https://api.open-meteo.com");
        json weatherResponse = check weatherApi->get(
            "/v1/forecast?latitude=" + lat.toString() +
            "&longitude=" + lon.toString() +
            "&current_weather=true"
        );

        return {
            "city": name,
            "latitude": lat,
            "longitude": lon,
            "weather": check weatherResponse.current_weather
        };
    }
}