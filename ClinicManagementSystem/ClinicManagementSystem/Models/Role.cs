namespace ClinicManagementSystem.Models
{
    public class Role
    {
        public int ID { get; set; }
        public string RoleDescription { get; set; } = string.Empty;
        public string ProgramPermission { get; set; } = "A";
        public DateTime RegisteredSince { get; set; } = DateTime.Now;

        public ICollection<UserRole>? UserRoles { get; set; }
    }
}