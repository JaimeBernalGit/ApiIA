namespace PhotoApi.Models.DTOs.Responses
{
    public class AlbumResponseDto
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public int UserId { get; set; }
        public string UserName { get; set; }
        public int PhotosCount { get; set; }
    }
}