using System.ComponentModel.DataAnnotations;

namespace PhotoApi.Models.DTOs.Requests
{
    public class CreateCategoryDto
    {
        [Required]
        [MaxLength(100)]
        public string Name { get; set; }
        
        [MaxLength(500)]
        public string Description { get; set; }
        
        [MaxLength(300)]
        public string IconUrl { get; set; }
    }
}