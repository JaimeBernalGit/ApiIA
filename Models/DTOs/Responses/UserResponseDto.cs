namespace PhotoApi.Models.DTOs.Responses
{
    public class UserResponseDto
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Username { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Website { get; set; }
        public string City { get; set; }
        public string CompanyName { get; set; }
        public int AlbumsCount { get; set; }
    }
}