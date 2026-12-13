using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ZZRent.Models
{
    [Table("vehicles")]
    public class Vehicle
    {
        [Key]
        public int Id { get; set; }

        [Required]
        [StringLength(50)]
        [Column("vehicle_type")]
        public string VehicleType { get; set; } = string.Empty;

        [Required]
        [StringLength(50)]
        public string Brand { get; set; } = string.Empty;

        [Required]
        [StringLength(50)]
        [Column("modell")]
        public string Model { get; set; } = string.Empty;

        [Required]
        public int Year { get; set; }

        [Required]
        [Column("daily_price")]
        public int DailyPrice { get; set; }

        [Required]
        [StringLength(30)]
        [Column("fuel")]
        public string FuelType { get; set; } = string.Empty;

        [Required]
        [StringLength(30)]
        public string Category { get; set; } = string.Empty;

        [Required]
        public bool Available { get; set; }

        [Required]
        [Column("vehicle_img")]
        public byte[] VehicleImage { get; set; } = Array.Empty<byte>();
    }
}
