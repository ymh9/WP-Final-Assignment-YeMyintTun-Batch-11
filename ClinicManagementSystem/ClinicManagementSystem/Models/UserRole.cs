namespace ClinicManagementSystem.Models
{
    public class UserRole
    {
        public int UserID { get; set; }
        public int RoleID { get; set; }
        public DateTime RegisteredSince { get; set; } = DateTime.Now;

        public User? User { get; set; }
        public Role? Role { get; set; }
    }
}