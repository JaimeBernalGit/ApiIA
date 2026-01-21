using System.ComponentModel.DataAnnotations;

namespace PhotoApi.Models.DTOs.Requests
{
    public class AssignTagDto
    {
        [Required]
        public int PhotoId { get; set; }
        
        [Required]
        public int TagId { get; set; }
    }
}