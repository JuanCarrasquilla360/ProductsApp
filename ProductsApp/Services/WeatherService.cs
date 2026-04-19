using ProductsApp.Models;
using System.Text.Json;

namespace ProductsApp.Services;

public class WeatherService
{
    private readonly HttpClient _http;
    private readonly IConfiguration _config;

    public WeatherService(HttpClient http, IConfiguration config)
    {
        _http = http;
        _config = config;
    }

    public async Task<WeatherResult> GetWeatherAsync(string city)
    {
        var baseUrl = _config["WeatherApi:BaseUrl"];
        var apiKey = _config["WeatherApi:ApiKey"];
        var units = _config["WeatherApi:Units"];
        var url = $"{baseUrl}?q={Uri.EscapeDataString(city)}&appid={apiKey}&units={units}&lang=es";

        try
        {
            var response = await _http.GetAsync(url);
            if (!response.IsSuccessStatusCode)
                return new WeatherResult { Success = false, Error = "Ciudad no encontrada." };

            using var json = await JsonDocument.ParseAsync(
                await response.Content.ReadAsStreamAsync());

            var root = json.RootElement;
            return new WeatherResult
            {
                Success = true,
                City = root.GetProperty("name").GetString()!,
                Country = root.GetProperty("sys").GetProperty("country").GetString()!,
                Temp = root.GetProperty("main").GetProperty("temp").GetDouble(),
                FeelsLike = root.GetProperty("main").GetProperty("feels_like").GetDouble(),
                Humidity = root.GetProperty("main").GetProperty("humidity").GetInt32(),
                Description = root.GetProperty("weather")[0].GetProperty("description").GetString()!,
                Icon = root.GetProperty("weather")[0].GetProperty("icon").GetString()!,
                WindSpeed = root.GetProperty("wind").GetProperty("speed").GetDouble()
            };
        }
        catch
        {
            return new WeatherResult { Success = false, Error = "Error al conectar con la API." };
        }
    }
}