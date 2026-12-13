using Microsoft.AspNetCore.Mvc;
using ZZRent.Data;
using ZZRent.Models;
using ZZRent.Models.DTOs;
using Microsoft.EntityFrameworkCore;

namespace ZZRent.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class RentsController : ControllerBase
    {
        private readonly ZZRentDbContext context;

        public RentsController(ZZRentDbContext dbContext)
        {
            context = dbContext;
        }

        [HttpGet]
        public async Task<IActionResult> Get()
        {
            var rents = await context.Rents.ToListAsync();

            return Ok(rents);
        }

        [HttpGet("{id}")]
        public async Task<IActionResult> GetById(int id)
        {
            var rent = await context.Rents.FindAsync(id);

            if (rent == null)
            {
                return NotFound("The requested rent was not found!");
            }

            return Ok(rent);
        }

        [HttpPost]
        public async Task<IActionResult> Add(AddRentDTO newRent)
        {
            var rent = new Rent
            {
                UserId = newRent.UserId,
                VehicleId = newRent.VehicleId,
                StartDate = newRent.StartDate,
                EndDate = newRent.EndDate,
                TotalPrice = newRent.TotalPrice,
                DriverId = newRent.DriverId
            };

            context.Rents.Add(rent);
            await context.SaveChangesAsync();

            return Ok(rent);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> Update(int id, UpdateRentDTO updatedRent)
        {
            var rent = await context.Rents.FindAsync(id);

            if (rent == null)
            {
                return NotFound("The requested rent was not found!");
            }

            rent.UserId = updatedRent.UserId;
            rent.VehicleId = updatedRent.VehicleId;
            rent.StartDate = updatedRent.StartDate;
            rent.EndDate = updatedRent.EndDate;
            rent.TotalPrice = updatedRent.TotalPrice;
            rent.DriverId = updatedRent.DriverId;

            await context.SaveChangesAsync();

            return Ok(rent);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            var rent = await context.Rents.FindAsync(id);

            if (rent == null)
            {
                return NotFound("The requested rent was not found!");
            }

            context.Rents.Remove(rent);
            await context.SaveChangesAsync();

            return Ok("Rent successfully deleted!");
        }
    }
}
