using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ClinicManagementSystem.Data;
using ClinicManagementSystem.Models;

namespace ClinicManagementSystem.Controllers
{
    [Authorize(Roles = "Administrator")]
    public class CostRateController : Controller
    {
        private readonly AppDbContext _context;

        public CostRateController(AppDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
        {
            var costRates = await _context.CostRate.OrderBy(c => c.CostCode).ToListAsync();
            return View(costRates);
        }

        public async Task<IActionResult> Details(int id)
        {
            var costRate = await _context.CostRate.FindAsync(id);
            if (costRate == null)
            {
                return NotFound();
            }
            return View(costRate);
        }

        public IActionResult Create()
        {
            return View(new CostRate());
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(CostRate costRate)
        {
            if (ModelState.IsValid)
            {
                if (string.IsNullOrEmpty(costRate.CostCode))
                {
                    string prefix = costRate.IorE == "I" ? "INC" : "EXP";
                    costRate.CostCode = prefix + DateTime.Now.ToString("yyyyMMddHHmmss");
                }

                costRate.RegisteredSince = DateTime.Now;
                _context.CostRate.Add(costRate);
                await _context.SaveChangesAsync();
                TempData["Success"] = "Cost Rate created successfully!";
                return RedirectToAction(nameof(Index));
            }
            return View(costRate);
        }

        public async Task<IActionResult> Edit(int id)
        {
            var costRate = await _context.CostRate.FindAsync(id);
            if (costRate == null)
            {
                return NotFound();
            }
            return View(costRate);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, CostRate costRate)
        {
            if (id != costRate.ID)
            {
                return NotFound();
            }

            if (ModelState.IsValid)
            {
                try
                {
                    _context.Update(costRate);
                    await _context.SaveChangesAsync();
                    TempData["Success"] = "Cost Rate updated successfully!";
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.CostRate.Any(e => e.ID == id))
                    {
                        return NotFound();
                    }
                    throw;
                }
                return RedirectToAction(nameof(Index));
            }
            return View(costRate);
        }

        public async Task<IActionResult> Delete(int id)
        {
            var costRate = await _context.CostRate.FindAsync(id);
            if (costRate == null)
            {
                return NotFound();
            }
            return View(costRate);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var costRate = await _context.CostRate.FindAsync(id);
            if (costRate != null)
            {
                _context.CostRate.Remove(costRate);
                await _context.SaveChangesAsync();
                TempData["Success"] = "Cost Rate deleted successfully!";
            }
            return RedirectToAction(nameof(Index));
        }
    }
}