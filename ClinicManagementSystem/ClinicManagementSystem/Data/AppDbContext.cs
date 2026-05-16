using Microsoft.EntityFrameworkCore;
using ClinicManagementSystem.Models;

namespace ClinicManagementSystem.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

        public DbSet<Role> Role { get; set; }
        public DbSet<Person> Person { get; set; }
        public DbSet<User> User { get; set; }
        public DbSet<UserRole> UserRole { get; set; }
        public DbSet<Patient> Patient { get; set; }
        public DbSet<CostRate> CostRate { get; set; }
        public DbSet<PatientVital> PatientVital { get; set; }
        public DbSet<PatientCheckInOut> PatientCheckInOut { get; set; }


        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<UserRole>()
                .HasKey(ur => new { ur.UserID, ur.RoleID });

            modelBuilder.Entity<User>()
                .HasOne(u => u.Person)
                .WithMany()
                .HasForeignKey(u => u.PersonNo)
                .HasPrincipalKey(p => p.PersonNo);

            modelBuilder.Entity<CostRate>()
                .ToTable("CostRate");  
            modelBuilder.Entity<CostRate>()
                .HasIndex(c => c.CostCode)
                .IsUnique();

 
            modelBuilder.Entity<PatientVital>()
                .ToTable("PatientVital");


            modelBuilder.Entity<PatientCheckInOut>()
                .ToTable("PatientCheckInOut");

            base.OnModelCreating(modelBuilder);
        }
    }
}