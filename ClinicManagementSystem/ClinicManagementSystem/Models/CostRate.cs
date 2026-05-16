namespace ClinicManagementSystem.Models
{
    public class CostRate
    {
        public int ID { get; set; }
        public string CostCode { get; set; } = string.Empty;
        public string CostName { get; set; } = string.Empty;
        public decimal CostAmount { get; set; }
        public string CostType { get; set; } = string.Empty;
        public string IorE { get; set; } = string.Empty;
        public string? AccountCode { get; set; }
        public DateTime RegisteredSince { get; set; } = DateTime.Now;
    }
}