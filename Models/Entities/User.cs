using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PhotoApi.Models.Entities
{
    [Table("Users")]
    public class User
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.None)] // ID viene de API externa
        public int Id { get; set; }
        
        [Required]
        [MaxLength(200)]
        public string Name { get; set; }
        
        [Required]
        [MaxLength(100)]
        public string Username { get; set; }
        
        [Required]
        [MaxLength(100)]
        public string Email { get; set; }
        
        [MaxLength(50)]
        public string Phone { get; set; }
        
        [MaxLength(200)]
        public string Website { get; set; }
        
        // Address fields
        [MaxLength(200)]
        public string Street { get; set; }
        
        [MaxLength(100)]
        public string Suite { get; set; }
        
        [MaxLength(100)]
        public string City { get; set; }
        
        [MaxLength(20)]
        public string Zipcode { get; set; }
        
        [Column(TypeName = "decimal(10, 7)")]
        public decimal? Lat { get; set; }
        
        [Column(TypeName = "decimal(10, 7)")]
        public decimal? Lng { get; set; }
        
        // Company fields
        [MaxLength(200)]
        public string CompanyName { get; set; }
        
        [MaxLength(300)]
        public string CompanyCatchPhrase { get; set; }
        
        [MaxLength(300)]
        public string CompanyBs { get; set; }
        
        // Control
        public DateTime ImportedAt { get; set; } = DateTime.UtcNow;
        public DateTime? LastSyncAt { get; set; }
        
        // Navigation properties
        public virtual ICollection<Album> Albums { get; set; }
        public virtual ICollection<PhotoComment> PhotoComments { get; set; }
        public virtual ICollection<Favorite> Favorites { get; set; }
    }
}