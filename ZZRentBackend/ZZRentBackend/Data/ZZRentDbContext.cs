using Microsoft.EntityFrameworkCore;
using ZZRent.Models;

namespace ZZRent.Data
{
    public class ZZRentDbContext : DbContext
    {
        public ZZRentDbContext(DbContextOptions<ZZRentDbContext> options) : base(options)
        {

        }
        public DbSet<Vehicle> Vehicles { get; set; }
        public DbSet<Driver> Drivers { get; set; }
        public DbSet<User> Users { get; set; }
        public DbSet<Rent> Rents { get; set; }

    }
}
