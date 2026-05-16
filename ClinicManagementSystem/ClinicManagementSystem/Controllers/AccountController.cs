using ClinicManagementSystem.Data;
using ClinicManagementSystem.Models;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Security.Claims;
using System.Security.Cryptography;
using System.Text;

namespace ClinicManagementSystem.Controllers
{
    public class AccountController : Controller
    {
        private readonly AppDbContext _context;

        public AccountController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult Login()
        {
            if (User.Identity?.IsAuthenticated == true)
                return RedirectToAction("Index", "Home");
            return View();
        }

        [HttpPost]
        public async Task<IActionResult> Login(LoginViewModel model)
        {
            if (!ModelState.IsValid)
                return View(model);

            string hashedPassword = ComputeMD5Hash(model.Password);

            Console.WriteLine($"=== LOGIN ATTEMPT ===");
            Console.WriteLine($"Username: {model.Username}");
            Console.WriteLine($"Entered Password (plain): {model.Password}");
            Console.WriteLine($"Entered Password (MD5): {hashedPassword}");

            var userExists = await _context.User
                .FirstOrDefaultAsync(u => u.UserCode == model.Username);

            if (userExists == null)
            {
                Console.WriteLine($"User '{model.Username}' not found in database!");
                ModelState.AddModelError("", "Invalid username or password");
                return View(model);
            }

            Console.WriteLine($"User found in database!");
            Console.WriteLine($"Stored Password Hash: {userExists.Password}");
            Console.WriteLine($"Passwords match: {userExists.Password == hashedPassword}");

            var user = await _context.User
                .Include(u => u.Person)
                .Include(u => u.UserRoles)
                    .ThenInclude(ur => ur.Role)
                .FirstOrDefaultAsync(u => u.UserCode == model.Username && u.Password == hashedPassword);

            if (user == null)
            {
                Console.WriteLine("Password verification FAILED!");
                ModelState.AddModelError("", "Invalid username or password");
                return View(model);
            }

            Console.WriteLine("Password verification SUCCESS!");

            var roles = user.UserRoles?.Select(ur => ur.Role?.RoleDescription ?? "").ToList() ?? new List<string>();

            Console.WriteLine($"Number of roles found: {roles.Count}");
            foreach (var role in roles)
            {
                Console.WriteLine($"Role: {role}");
            }
            if (roles.Count == 0 && user.Person != null)
            {
                Console.WriteLine("No roles found, checking PersonType...");
                string defaultRole = user.Person.PersonType switch
                {
                    "D" => "Doctor",
                    "N" => "Nurse",
                    "O" => "Operator",
                    "A" => "Administrator",
                };
                roles.Add(defaultRole);
                Console.WriteLine($"Assigned default role: {defaultRole}");
            }


            var claims = new List<Claim>
            {
                new Claim(ClaimTypes.Name, user.UserCode),
                new Claim(ClaimTypes.NameIdentifier, user.ID.ToString()),
                new Claim("PersonNo", user.PersonNo),
                new Claim("FullName", user.Person?.FullName ?? user.UserCode)
            };


            foreach (var role in roles)
            {
                claims.Add(new Claim(ClaimTypes.Role, role));
                Console.WriteLine($"Added role claim: {role}");
            }

            var identity = new ClaimsIdentity(claims, CookieAuthenticationDefaults.AuthenticationScheme);
            var principal = new ClaimsPrincipal(identity);

            await HttpContext.SignInAsync(CookieAuthenticationDefaults.AuthenticationScheme, principal,
                new AuthenticationProperties
                {
                    IsPersistent = model.RememberMe,
                    ExpiresUtc = DateTime.UtcNow.AddHours(8)
                });

            Console.WriteLine($"Login successful! Redirecting to Home...");
            return RedirectToAction("Index", "Home");
        }

        public async Task<IActionResult> Logout()
        {
            await HttpContext.SignOutAsync(CookieAuthenticationDefaults.AuthenticationScheme);
            return RedirectToAction("Login", "Account");
        }

        public IActionResult AccessDenied()
        {
            return View();
        }


        private string ComputeMD5Hash(string input)
        {
            using (MD5 md5 = MD5.Create())
            {
                byte[] inputBytes = Encoding.UTF8.GetBytes(input);
                byte[] hashBytes = md5.ComputeHash(inputBytes);

                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < hashBytes.Length; i++)
                {
                    sb.Append(hashBytes[i].ToString("x2"));
                }
                return sb.ToString();
            }
        }

        [AllowAnonymous]
        public async Task<IActionResult> Debug()
        {
            var users = await _context.User.Select(u => new { u.ID, u.UserCode, u.Password }).ToListAsync();
            ViewBag.Users = users;
            ViewBag.TestHash = ComputeMD5Hash("nurse123");
            return View();
        }
    }
}