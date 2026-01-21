using System.ComponentModel.DataAnnotations;

namespace PhotoApi.Models.DTOs.Requests
{
    public class AssignCategoryDto
    {
        [Required]
        public int PhotoId { get; set; }
        
        [Required]
        public int CategoryId { get; set; }
    }
}