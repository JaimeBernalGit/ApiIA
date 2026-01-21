using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PhotoApi.Models.Entities
{
    [Table("PhotoTags")]
    public class PhotoTag
    {
        [Required]
        public int PhotoId { get; set; }
        
        [Required]
        public int TagId { get; set; }
        
        public DateTime AssignedAt { get; set; } = DateTime.UtcNow;
        
        // Navigation properties
        [ForeignKey("PhotoId")]
        public virtual Photo Photo { get; set; }
        
        [ForeignKey("TagId")]
        public virtual Tag Tag { get; set; }
    }
}