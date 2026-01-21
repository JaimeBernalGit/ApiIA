using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PhotoApi.Models.Entities
{
    [Table("PhotoComments")]
    public class PhotoComment
    {
        [Key]
        public int Id { get; set; }
        
        [Required]
        public int PhotoId { get; set; }
        
        [Required]
        public int UserId { get; set; }
        
        [Required]
        [MaxLength(1000)]
        public string Comment { get; set; }
        
        [Range(1, 5)]
        public int? Rating { get; set; }
        
        public bool IsApproved { get; set; } = true;
        
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime? UpdatedAt { get; set; }
        
        // Navigation properties
        [ForeignKey("PhotoId")]
        public virtual Photo Photo { get; set; }
        
        [ForeignKey("UserId")]
        public virtual User User { get; set; }
    }
}