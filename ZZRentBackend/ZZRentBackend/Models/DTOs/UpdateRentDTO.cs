using System.ComponentModel.DataAnnotations;

namespace ZZRent.Models.DTOs
{
    public class UpdateRentDTO
    {
        [Required]
        public int UserId { get; set; }

        [Required]
        public int VehicleId { get; set; }

        [Required]
        public DateTime StartDate { get; set; }

        [Required]
        public DateTime EndDate { get; set; }

        [Required]
        public int TotalPrice { get; set; }

        public int? DriverId { get; set; }
    }
}
