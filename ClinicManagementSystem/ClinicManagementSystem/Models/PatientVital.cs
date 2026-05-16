namespace ClinicManagementSystem.Models
{
    public class PatientVital
    {
        public int ID { get; set; }
        public string? BP { get; set; }
        public decimal? Oximeter { get; set; }
        public decimal? Weight { get; set; }
        public int? RespRate { get; set; }
        public decimal? Height { get; set; }
        public DateTime DateTime { get; set; }
        public string OperatorNo { get; set; } = string.Empty;
    }
}