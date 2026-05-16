namespace ClinicManagementSystem.Models
{
    public class Patient
    {
        public int ID { get; set; }
        public string PatientNo { get; set; } = string.Empty;
        public string FullName { get; set; } = string.Empty;
        public DateTime? DOB { get; set; }
        public int? Age { get; set; }
        public string? Sex { get; set; }
        public string? BloodGroup { get; set; }
        public string? Alergy { get; set; }
        public string? FatherName { get; set; }
        public string? SpouseName { get; set; }
        public string? StreetName { get; set; }
        public string? Block { get; set; }
        public string? Township { get; set; }
        public string? City { get; set; }
        public DateTime RegisteredSince { get; set; } = DateTime.Now;
    }
}