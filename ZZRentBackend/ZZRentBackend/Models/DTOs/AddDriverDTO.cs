using System.ComponentModel.DataAnnotations;

namespace ZZRent.Models.DTOs
{
    public class AddDriverDTO
    {
        [Required]
        [StringLength(100)]
        public string Name { get; set; } = string.Empty;

        [StringLength(20)]
        public string? PhoneNumber { get; set; }
    }
}
