using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PhotoApi.Models.Entities
{
    [Table("Photos")]
    public class Photo
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.None)] // ID viene de API externa
        public int Id { get; set; }
        
        [Required]
        public int AlbumId { get; set; }
        
        [Required]
        [MaxLength(500)]
        public string Title { get; set; }
        
        [Required]
        [MaxLength(500)]
        public string Url { get; set; }
        
        [MaxLength(500)]
        public string ThumbnailUrl { get; set; }
        
        // Control
        public DateTime ImportedAt { get; set; } = DateTime.UtcNow;
        public DateTime? LastSyncAt { get; set; }
        
        // Navigation properties
        [ForeignKey("AlbumId")]
        public virtual Album Album { get; set; }
        
        public virtual ICollection<PhotoComment> PhotoComments { get; set; }
        public virtual ICollection<Favorite> Favorites { get; set; }
        public virtual ICollection<PhotoCategory> PhotoCategories { get; set; }
        public virtual ICollection<PhotoTag> PhotoTags { get; set; }
    }
}