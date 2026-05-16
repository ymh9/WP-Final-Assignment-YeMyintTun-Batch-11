namespace ClinicManagementSystem.Models
{
    public class DoctorViewModel
    {
        public int ID { get; set; }
        public string PersonNo { get; set; } = string.Empty;
        public string FullName { get; set; } = string.Empty;
        public string? Qualification { get; set; }
        public string? Specializing { get; set; }
        public string? StreetName { get; set; }
        public string? Block { get; set; }
        public string? Township { get; set; }
        public string? City { get; set; }
        public DateTime RegisteredSince { get; set; }
    }
}