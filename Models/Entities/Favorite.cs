using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PhotoApi.Models.Entities
{
    [Table("Favorites")]
    public class Favorite
    {
        [Key]
        public int Id { get; set; }
        
        [Required]
        public int UserId { get; set; }
        
        [Required]
        public int PhotoId { get; set; }
        
        [MaxLength(300)]
        public string Note { get; set; }
        
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        
        // Navigation properties
        [ForeignKey("UserId")]
        public virtual User User { get; set; }
        
        [ForeignKey("PhotoId")]
        public virtual Photo Photo { get; set; }
    }
}