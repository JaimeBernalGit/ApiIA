using System.ComponentModel.DataAnnotations;

namespace PhotoApi.Models.DTOs.Requests
{
    public class CreateTagDto
    {
        [Required]
        [MaxLength(50)]
        public string Name { get; set; }
        
        [RegularExpression("^#[0-9A-Fa-f]{6}$", ErrorMessage = "Color must be in hex format (#RRGGBB)")]
        public string Color { get; set; } = "#3B82F6";
    }
}
