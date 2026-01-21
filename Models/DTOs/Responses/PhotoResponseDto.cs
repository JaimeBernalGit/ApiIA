using System.Collections.Generic;

namespace PhotoApi.Models.DTOs.Responses
{
    public class PhotoResponseDto
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Url { get; set; }
        public string ThumbnailUrl { get; set; }
        public int AlbumId { get; set; }
        public string AlbumTitle { get; set; }
        public List<string> Categories { get; set; } = new List<string>();
        public List<TagDto> Tags { get; set; } = new List<TagDto>();
        public int CommentsCount { get; set; }
        public int FavoritesCount { get; set; }
    }
    
    public class TagDto
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Color { get; set; }
    }
}