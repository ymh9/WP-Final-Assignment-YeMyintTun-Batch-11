namespace ClinicManagementSystem.Models
{
    public class PatientCheckInOut
    {
        public int ID { get; set; }
        public DateTime DateTime { get; set; }
        public string PatientNo { get; set; } = string.Empty;
        public int? PatientVitalID { get; set; }
        public string? DoctorNo { get; set; }
        public TimeSpan? CIN_TIME { get; set; }
        public TimeSpan? COUT_TIME { get; set; }
        public bool? isServed { get; set; }
        public bool? isBilled { get; set; }
    }
}