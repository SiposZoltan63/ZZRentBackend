using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ZZRent.Data;
using ZZRent.Models;
using ZZRent.Models.DTOs;

namespace ZZRent.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class VehiclesController : ControllerBase
    {
        private readonly ZZRentDbContext context;

        public VehiclesController(ZZRentDbContext dbContext)
        {
            context = dbContext;
        }
        [HttpGet]
        public async Task<IActionResult> Get()
        {
            var vehicles = await context.Vehicles.ToListAsync();

            return Ok(vehicles);
        }

        [HttpGet("{id}")]
        public async Task<IActionResult> GetById(int id)
        {
            var vehicle = await context.Vehicles.FindAsync(id);

            if (vehicle == null)
            {
                return NotFound("The requested vehicle was not found!");
            }

            return Ok(vehicle);
        }

        [HttpPost]
        public async Task<IActionResult> Add(AddVehicleDTO newVehicle)
        {
            var vehicle = new Vehicle
            {
                VehicleType = newVehicle.VehicleType,
                Brand = newVehicle.Brand,
                Year = newVehicle.Year,
                DailyPrice = newVehicle.DailyPrice,
                FuelType = newVehicle.FuelType,
                Category = newVehicle.Category,
                Available = newVehicle.Available
            };

            context.Vehicles.Add(vehicle);
            await context.SaveChangesAsync();

            return Ok(vehicle);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> Update(int id, UpdateVehicleDTO updatedVehicle)
        {
            var vehicle = await context.Vehicles.FindAsync(id);

            if (vehicle == null)
            {
                return NotFound("The vehicle was not found!");
            }

            vehicle.VehicleType = updatedVehicle.VehicleType;
            vehicle.Brand = updatedVehicle.Brand;
            vehicle.Year = updatedVehicle.Year;
            vehicle.DailyPrice = updatedVehicle.DailyPrice;
            vehicle.FuelType = updatedVehicle.FuelType;
            vehicle.Category = updatedVehicle.Category;
            vehicle.Available = updatedVehicle.Available;
            vehicle.VehicleImage = updatedVehicle.VehicleImage;

            await context.SaveChangesAsync();

            return Ok(vehicle);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            var vehicle = await context.Vehicles.FindAsync(id);

            if (vehicle == null)
            {
                return NotFound("The vehicle was not found!");
            }

            context.Vehicles.Remove(vehicle);
            await context.SaveChangesAsync();

            return Ok("The vehicle was successfully deleted!");
        }
    }
}
