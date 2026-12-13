using Microsoft.AspNetCore.Mvc;
using ZZRent.Models;
using ZZRent.Models.DTOs;
using Microsoft.EntityFrameworkCore;
using ZZRent.Data;

namespace ZZRent.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class DriversController : ControllerBase
    {
        private readonly ZZRentDbContext context;
        public DriversController(ZZRentDbContext dbContext)
        {
            context = dbContext;
        }

        [HttpGet]
        public async Task<IActionResult> Get()
        {
            var drivers = await context.Drivers.ToListAsync();

            return Ok(drivers);
        }

        [HttpGet("{id}")]
        public async Task<IActionResult> GetById(int id)
        {
            var driver = await context.Drivers.FindAsync(id);

            if (driver == null)
            {
                return NotFound("The requested driver was not found!");
            }

            return Ok(driver);
        }

        [HttpPost]
        public async Task<IActionResult> Add(AddDriverDTO newDriver)
        {
            var driver = new Driver
            {
                Name = newDriver.Name,
                PhoneNumber = newDriver.PhoneNumber
            };

            context.Drivers.Add(driver);
            await context.SaveChangesAsync();

            return Ok(driver);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> Update(int id, UpdateDriverDTO updatedDriver)
        {
            var driver = await context.Drivers.FindAsync(id);

            if (driver == null)
            {
                return NotFound("The requested driver was not found!");
            }

            driver.Name = updatedDriver.Name;
            driver.PhoneNumber = updatedDriver.PhoneNumber;

            await context.SaveChangesAsync();

            return Ok(driver);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            var driver = await context.Drivers.FindAsync(id);

            if (driver == null)
            {
                return NotFound("The requested driver was not found!");
            }

            context.Drivers.Remove(driver);
            await context.SaveChangesAsync();

            return Ok("The driver was successfully deleted!");
        }
    }
}
