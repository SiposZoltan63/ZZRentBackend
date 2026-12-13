using System.ComponentModel.DataAnnotations;

namespace ZZRent.Models.DTOs
{
    public class UpdateVehicleDTO
    {
        [Required]
        [StringLength(50)]
        public string VehicleType { get; set; } = string.Empty;

        [Required]
        [StringLength(50)]
        public string Brand { get; set; } = string.Empty;

        [Required]
        [StringLength(50)]
        public string Model { get; set; } = string.Empty;

        [Required]
        public int Year { get; set; }

        [Required]
        public int DailyPrice { get; set; }

        [Required]
        [StringLength(30)]
        public string FuelType { get; set; } = string.Empty;

        [Required]
        [StringLength(30)]
        public string Category { get; set; } = string.Empty;

        [Required]
        public bool Available { get; set; }

        [Required]
        public byte[] VehicleImage { get; set; } = Array.Empty<byte>();
    }
}
