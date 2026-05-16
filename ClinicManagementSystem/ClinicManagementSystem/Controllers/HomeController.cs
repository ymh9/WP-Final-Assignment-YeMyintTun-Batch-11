using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;

namespace ClinicManagementSystem.Controllers
{
    [Authorize]  
    public class HomeController : Controller
    {
        public IActionResult Index()
        {
            var userRole = User.FindFirst(ClaimTypes.Role)?.Value;
            var userName = User.FindFirst("FullName")?.Value ?? User.Identity?.Name;

            ViewBag.UserName = userName;
            ViewBag.UserRole = userRole;

            return View();
        }

        public IActionResult AdminDashboard()
        {
            return View();
        }

        [Authorize(Roles = "Doctor")]
        public IActionResult DoctorDashboard()
        {
            return View();
        }

        [Authorize(Roles = "Nurse")]
        public IActionResult NurseDashboard()
        {
            return View();
        }

        [Authorize(Roles = "Admin,Doctor")]
        public IActionResult PatientManagement()
        {
            return View();
        }
        [Authorize(Roles = "Operator")]
        public IActionResult OperatorDashboard()
        {
            return View();
        }

        [AllowAnonymous]  
        public IActionResult AccessDenied()
        {
            return View();
        }
    }
}