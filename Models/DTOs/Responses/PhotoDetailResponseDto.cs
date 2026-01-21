using System;
using System.Collections.Generic;

namespace PhotoApi.Models.DTOs.Responses
{
    public class PhotoDetailResponseDto
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Url { get; set; }
        public string ThumbnailUrl { get; set; }
        public AlbumInfoDto Album { get; set; }
        public UserInfoDto User { get; set; }
        public List<string> Categories { get; set; } = new List<string>();
        public List<TagDto> Tags { get; set; } = new List<TagDto>();
        public List<CommentDto> Comments { get; set; } = new List<CommentDto>();
    }
    
    public class AlbumInfoDto
    {
        public int Id { get; set; }
        public string Title { get; set; }
    }
    
    public class UserInfoDto
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Username { get; set; }
    }
    
    public class CommentDto
    {
        public int Id { get; set; }
        public string Comment { get; set; }
        public int? Rating { get; set; }
        public string UserName { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}