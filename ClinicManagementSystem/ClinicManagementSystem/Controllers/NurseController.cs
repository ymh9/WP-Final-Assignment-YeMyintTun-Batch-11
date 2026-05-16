using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ClinicManagementSystem.Data;
using ClinicManagementSystem.Models;

namespace ClinicManagementSystem.Controllers
{
    [Authorize(Roles = "Nurse")]
    public class NurseController : Controller
    {
        private readonly AppDbContext _context;

        public NurseController(AppDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> PatientVitals()
        {
            var vitals = await _context.PatientVital
                .OrderByDescending(pv => pv.DateTime)
                .ToListAsync();

            return View(vitals);
        }

        public async Task<IActionResult> PatientCheckInOut()
        {
            var checkInOuts = await _context.PatientCheckInOut
                .OrderByDescending(c => c.DateTime)
                .ToListAsync();

            return View(checkInOuts);
        }
    }
}