using Microsoft.AspNetCore.Mvc;
using ProductsApp.Services;

namespace ProductsApp.Controllers;

public class WeatherController : Controller
{
    private readonly WeatherService _weather;
    public WeatherController(WeatherService weather) => _weather = weather;

    public IActionResult Index() => View();

    [HttpPost]
    public async Task<IActionResult> Search(string city)
    {
        if (string.IsNullOrWhiteSpace(city))
        {
            ModelState.AddModelError("", "Ingresa el nombre de una ciudad.");
            return View("Index");
        }
        var result = await _weather.GetWeatherAsync(city);
        return View("Index", result);
    }
}