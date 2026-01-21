using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PhotoApi.Models.Entities
{
    [Table("PhotoCategories")]
    public class PhotoCategory
    {
        [Required]
        public int PhotoId { get; set; }
        
        [Required]
        public int CategoryId { get; set; }
        
        public DateTime AssignedAt { get; set; } = DateTime.UtcNow;
        
        // Navigation properties
        [ForeignKey("PhotoId")]
        public virtual Photo Photo { get; set; }
        
        [ForeignKey("CategoryId")]
        public virtual Category Category { get; set; }
    }
}