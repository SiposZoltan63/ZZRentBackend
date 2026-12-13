using Microsoft.AspNetCore.Mvc;
using ZZRent.Data;
using ZZRent.Models;
using ZZRent.Models.DTOs;
using Microsoft.EntityFrameworkCore;

namespace ZZRent.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class UsersController : ControllerBase
    {
        private readonly ZZRentDbContext context;

        public UsersController(ZZRentDbContext dbContext)
        {
            context = dbContext;
        }

        [HttpGet]
        public async Task<IActionResult> Get()
        {
            var users = await context.Users.ToListAsync();

            return Ok(users);
        }

        [HttpGet("{id}")]
        public async Task<IActionResult> GetById(int id)
        {
            var user = await context.Users.FindAsync(id);

            if (user == null)
            {
                return NotFound("The requested user was not found!");
            }

            return Ok(user);
        }

        [HttpPost]
        public async Task<IActionResult> Add(AddUserDTO newUser)
        {
            var user = new User
            {
                Name = newUser.Name,
                Email = newUser.Email,
                Password = newUser.Password
            };

            context.Users.Add(user);
            await context.SaveChangesAsync();

            return Ok(user);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> Update(int id, UpdateUserDTO updatedUser)
        {
            var user = await context.Users.FindAsync(id);

            if (user == null)
            {
                return NotFound("The requested user was not found!");
            }

            user.Name = updatedUser.Name;
            user.Email = updatedUser.Email;
            user.Password = updatedUser.Password;

            await context.SaveChangesAsync();

            return Ok(user);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            var user = await context.Users.FindAsync(id);

            if (user == null)
            {
                return NotFound("The requested user was not found!");
            }

            context.Users.Remove(user);
            await context.SaveChangesAsync();

            return Ok("User successfully deleted!");
        }
    }
}
