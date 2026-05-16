using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ClinicManagementSystem.Data;
using ClinicManagementSystem.Models;

namespace ClinicManagementSystem.Controllers
{
    [Authorize(Roles = "Administrator,Operator")]
    public class DoctorController : Controller
    {
        private readonly AppDbContext _context;

        public DoctorController(AppDbContext context)
        {
            _context = context;
        }


        public async Task<IActionResult> Index()
        {

            var doctors = await _context.Person
                .Where(p => p.PersonType == "D")
                .OrderBy(p => p.FullName)
                .Select(p => new DoctorViewModel
                {
                    ID = p.ID,
                    PersonNo = p.PersonNo,
                    FullName = p.FullName,
                    Qualification = p.Qualification,
                    Specializing = p.Specializing,
                    StreetName = p.StreetName,
                    Block = p.Block,
                    Township = p.Township,
                    City = p.City,
                    RegisteredSince = p.RegisteredSince
                })
                .ToListAsync();

            return View(doctors);
        }

        public async Task<IActionResult> Details(int id)
        {
            var doctor = await _context.Person
                .Where(p => p.PersonType == "D" && p.ID == id)
                .Select(p => new DoctorViewModel
                {
                    ID = p.ID,
                    PersonNo = p.PersonNo,
                    FullName = p.FullName,
                    Qualification = p.Qualification,
                    Specializing = p.Specializing,
                    StreetName = p.StreetName,
                    Block = p.Block,
                    Township = p.Township,
                    City = p.City,
                    RegisteredSince = p.RegisteredSince
                })
                .FirstOrDefaultAsync();

            if (doctor == null)
            {
                return NotFound();
            }

            return View(doctor);
        }
    }
}