using System.ComponentModel.DataAnnotations;

namespace PhotoApi.Models.DTOs.Requests
{
    public class CreateFavoriteDto
    {
        [Required]
        public int UserId { get; set; }
        
        [Required]
        public int PhotoId { get; set; }
        
        [MaxLength(300)]
        public string Note { get; set; }
    }
}