using System.ComponentModel.DataAnnotations;

namespace ProductsApp.Models;

public class Product
{
    public int Id { get; set; }

    [Required, MaxLength(100)]
    public string Name { get; set; } = string.Empty;

    [Required, MaxLength(500)]
    public string Description { get; set; } = string.Empty;

    [Required, Range(0.01, 999999)]
    public decimal Price { get; set; }

    public DateTime CreatedDate { get; set; }
}