using System.ComponentModel.DataAnnotations;

namespace PhotoApi.Models.DTOs.Requests
{
    public class CreateCommentDto
    {
        [Required]
        public int PhotoId { get; set; }
        
        [Required]
        public int UserId { get; set; }
        
        [Required]
        [MaxLength(1000)]
        public string Comment { get; set; }
        
        [Range(1, 5)]
        public int? Rating { get; set; }
    }
}